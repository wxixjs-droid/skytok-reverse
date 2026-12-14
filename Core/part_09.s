// @function 9b70c   
sub_9b70c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3710976
	ldr	x1, [x8, #552]  // sel openPatcher
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9b740   
sub_9b740:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3346432
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1855488
	ldr	d0, [x8, #1600]
	adr	x8, #92
	nop
	str	d0, [sp, #16]
	adrp	x9, #3346432
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #3702784
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	add	x3, sp, #8
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 9b7d0   
sub_9b7d0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3723264
	ldr	x0, [x8, #3416]
	adrp	x8, #3698688
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #3710976
	ldr	x1, [x8, #568]  // sel downloadVideoFromAweme:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9b820   
sub_9b820:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3346432
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1855488
	ldr	d0, [x8, #1600]
	adr	x8, #92
	nop
	str	d0, [sp, #16]
	adrp	x9, #3346432
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #3702784
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	add	x3, sp, #8
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 9b8b0   
sub_9b8b0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3723264
	ldr	x0, [x8, #3416]
	adrp	x8, #3698688
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #3710976
	ldr	x1, [x8, #576]  // sel downloadAudioFromAweme:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9b900   
sub_9b900:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x0, [x19, #32]
	adrp	x8, #3702784
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3444736  // str "uid"
	add	x2, x2, #2048
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #32]
	adrp	x2, #3452928  // str "name"
	add	x2, x2, #1792
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3710976
	ldr	x1, [x8, #600]  // sel ownerEditUID:name:
	mov	x0, x20
	mov	x2, x22
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9b9a4   
sub_9b9a4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x0, [x19, #32]
	adrp	x8, #3702784
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3444736  // str "uid"
	add	x2, x2, #2048
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #32]
	adrp	x2, #3452928  // str "name"
	add	x2, x2, #1792
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3710976
	ldr	x1, [x8, #608]  // sel ownerRecommend:name:
	mov	x0, x20
	mov	x2, x22
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9ba48   
sub_9ba48:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x19, [x19, #32]
	adrp	x8, #3723264
	ldr	x0, [x8, #2928]
	adrp	x8, #3698688
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #3504]  // sel currentUsername
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3710976
	ldr	x1, [x8, #608]  // sel ownerRecommend:name:
	mov	x0, x20
	mov	x2, x19
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9bae0   
sub_9bae0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3710976
	ldr	x1, [x8, #616]  // sel ownerShowRecs
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9bb14   
sub_9bb14:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3710976
	ldr	x1, [x8, #624]  // sel ownerAskUID
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9bb48   
sub_9bb48:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3710976
	ldr	x1, [x8, #632]  // sel ownerShowGrantedPage:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9bb80   
sub_9bb80:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3710976
	ldr	x1, [x8, #640]  // sel ownerAskServer
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9bbb4   
sub_9bbb4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3710976
	ldr	x1, [x8, #648]  // sel ownerAskToken
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9bbe8   
sub_9bbe8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3710976
	ldr	x1, [x8, #656]  // sel ownerExport
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9bc1c   
sub_9bc1c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	add	x0, x19, #48
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	ldr	x4, [x19, #32]
	adrp	x8, #3710976
	ldr	x1, [x8, #296]  // sel toggleDisclosure:key:rows:
	adrp	x3, #3477504  // str "admin"
	add	x3, x3, #32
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

// @function 9bc84   
sub_9bc84:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3710976
	ldr	x1, [x8, #672]  // sel pickMyColor
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9bcb8   
sub_9bcb8:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x1
	mov	x21, x0
	eor	w22, w1, #0x1
	adrp	x8, #3346432
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1855488
	ldr	d0, [x8, #1600]
	adr	x8, #148
	nop
	adrp	x9, #3416064
	add	x9, x9, #1152
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x23, sp, #8
	add	x19, x23, #32
	add	x1, x0, #32
	mov	x0, x19
	bl	imp_objc_copyWeak
	strb	w20, [sp, #56]
	add	x20, x23, #40
	add	x1, x21, #40
	mov	x0, x20
	bl	imp_objc_copyWeak
	add	x1, sp, #8
	mov	x0, x22
	bl	sub_2308b8
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9bd84   
sub_9bd84:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #3346432
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	tbnz	w1, #0, L9befc
	mov	x20, x0
	ldrb	w8, [x0, #48]
	cmp	w8, #0
	cset	w21, eq
	add	x22, x0, #32
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #2696]  // sel setOn:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3723264
	ldr	x22, [x8, #2728]
	add	x0, x20, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x0, #3452928  // str "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c"
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3452928  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #16]
	adrp	x26, #3723264
	ldr	x0, [x26, #2592]
	adrp	x8, #3698688
	ldr	x24, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #16
	mov	x1, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3457024  // str "exclamationmark.triangle"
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
	adrp	x8, #3702784
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3416064
	add	x8, x8, #1120
	str	x8, [sp]
	mov	x0, x22
	mov	x2, x20
	mov	x3, x21
	mov	x4, x19
	mov	x5, x25
	mov	x6, x24
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L9befc:
	ldr	x8, [sp, #24]
	adrp	x9, #3346432
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L9bf30
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret
L9bf30:
	bl	imp___stack_chk_fail

// @function 9bf34   
sub_9bf34:
	ret

// @function 9bf38   
sub_9bf38:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	bl	sub_221468
	tbnz	w0, #0, L9bfc4
	add	x21, x19, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3346432
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1855488
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #112
	nop
	adrp	x9, #3411968
	add	x9, x9, #2960
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x20, x8, #32
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_copyWeak
	add	x1, sp, #8
	mov	x0, x19
	bl	sub_227460
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
L9bfc4:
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

// @function 9bff0   
sub_9bff0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9c024   
sub_9c024:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	add	x21, x0, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3342336
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1851392
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #112
	nop
	adrp	x9, #3342336
	add	x9, x9, #2176
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x20, x8, #32
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_copyWeak
	add	x1, sp, #8
	mov	x0, x19
	bl	sub_2298b8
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

// @function 9c0d0   
sub_9c0d0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9c104   
sub_9c104:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	add	x21, x0, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3342336
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1851392
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #112
	nop
	adrp	x9, #3407872
	add	x9, x9, #2960
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x20, x8, #32
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_copyWeak
	add	x1, sp, #8
	mov	x0, x19
	bl	sub_227460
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

// @function 9c1b0   
sub_9c1b0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9c1e4   
sub_9c1e4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3719168
	ldr	x0, [x8, #2928]
	adrp	x8, #3694592
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #3280]  // sel setNickGradientOn:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9c260   
sub_9c260:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3706880
	ldr	x1, [x8, #720]  // sel editMyCustom
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9c294   
sub_9c294:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3706880
	ldr	x1, [x8, #752]  // sel pickMyGradient
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9c2c8   
sub_9c2c8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3706880
	ldr	x1, [x8, #760]  // sel pickMyOrder
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9c2fc   
sub_9c2fc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3461120  // str "\u041c\u043e\u0438 \u0431\u0435\u0439\u0434\u0436\u0438"
	add	x0, x0, #1088
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #3480]  // sel openSection:from:
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9c35c   
sub_9c35c:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #3342336
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #8]
	adrp	x8, #3719168
	ldr	x19, [x8, #3848]
	ldr	x8, [x0, #32]
	str	x8, [sp]
	adrp	x8, #3719168
	ldr	x0, [x8, #2592]
	adrp	x8, #3694592
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3706880
	ldr	x1, [x8, #776]  // sel showBadges:startingAt:
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #8]
	adrp	x9, #3342336
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L9c3fc
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret
L9c3fc:
	bl	imp___stack_chk_fail

// @function 9c400   
sub_9c400:
	sub	sp, sp, #256
	stp	x28, x27, [sp, #160]
	stp	x26, x25, [sp, #176]
	stp	x24, x23, [sp, #192]
	stp	x22, x21, [sp, #208]
	stp	x20, x19, [sp, #224]
	stp	x29, x30, [sp, #240]
	add	x29, sp, #240
	mov	x22, x0
	adrp	x8, #3342336
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3436544  // str "auto"
	add	x8, x8, #2240
	adrp	x9, #3452928  // str "en"
	add	x9, x9, #3168
	stp	x8, x9, [sp, #96]
	adrp	x8, #3452928  // str "ru"
	add	x8, x8, #2976
	adrp	x9, #3452928  // str "uk"
	add	x9, x9, #3040
	stp	x8, x9, [sp, #112]
	adrp	x8, #3452928  // str "be"
	add	x8, x8, #3104
	adrp	x9, #3452928  // str "kk"
	add	x9, x9, #3552
	stp	x8, x9, [sp, #128]
	adrp	x28, #3719168
	ldr	x0, [x28, #2592]
	adrp	x8, #3694592
	ldr	x21, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #96
	mov	x1, x21
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3719168
	ldr	x0, [x8, #2568]
	adrp	x8, #3694592
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3436544  // str "app.language"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3719168
	ldr	x0, [x8, #2632]
	adrp	x8, #3694592
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x27, #9223372036854775807
	cbz	w0, L9c52c
	adrp	x8, #3698688
	ldr	x1, [x8, #3840]  // sel indexOfObject:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x27, x0
L9c52c:
	adrp	x8, #3719168
	ldr	x24, [x8, #2728]
	add	x26, x22, #32
	mov	x0, x26
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x0, #3469312  // str "\u042f\u0437\u044b\u043a"
	add	x0, x0, #2496
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3465216  // str "\u041a\u0430\u043a \u0432 TikTok"
	add	x0, x0, #608
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3473408  // str "English"
	add	x8, x8, #1568
	adrp	x9, #3473408  // str "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"
	add	x9, x9, #1600
	stp	x0, x8, [sp, #48]
	adrp	x8, #3473408  // str "\u0423\u043a\u0440\u0430\u0457\u043d\u0441\u044c\u043a\u0430"
	add	x8, x8, #1632
	adrp	x10, #3473408  // str "\u0411\u0435\u043b\u0430\u0440\u0443\u0441\u043a\u0430\u044f"
	add	x10, x10, #1664
	stp	x9, x8, [sp, #64]
	adrp	x8, #3473408  // str "\u049a\u0430\u0437\u0430\u049b\u0448\u0430"
	add	x8, x8, #1696
	stp	x10, x8, [sp, #80]
	ldr	x0, [x28, #2592]
	add	x2, sp, #48
	mov	x1, x21
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x8, #9223372036854775807
	cmp	x27, x8
	csel	x27, xzr, x27, eq
	adrp	x8, #3342336
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1851392
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #244
	nop
	adrp	x9, #3346432
	add	x9, x9, #336
	stp	x8, x9, [sp, #16]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #32]
	mov	x8, sp
	add	x21, x8, #40
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_copyWeak
	adrp	x8, #3698688
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	mov	x7, sp
	mov	x0, x24
	mov	x2, x22
	mov	x3, x23
	mov	x4, x28
	mov	x5, #0
	mov	x6, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3342336
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L9c6c4
	ldp	x29, x30, [sp, #240]
	ldp	x20, x19, [sp, #224]
	ldp	x22, x21, [sp, #208]
	ldp	x24, x23, [sp, #192]
	ldp	x26, x25, [sp, #176]
	ldp	x28, x27, [sp, #160]
	add	sp, sp, #256
	ret
L9c6c4:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9c6e0   
sub_9c6e0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3719168
	ldr	x0, [x8, #2568]
	adrp	x8, #3694592
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, #32]
	adrp	x8, #3694592
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3436544  // str "app.language"
	add	x3, x3, #2208
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	add	x19, x20, #40
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3702784
	ldr	x23, [x8, #2896]  // sel page
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L9c7ec
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #3752]  // sel tileNameFor:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	w28, #0
	mov	w27, #1
	b	L9c804
L9c7ec:
	adrp	x0, #3461120  // str "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043c\u043e\u0434\u0430"
	add	x0, x0, #1152
	bl	sub_38ac0
	mov	x24, x0
	mov	w27, #0
	mov	w28, #1
L9c804:
	mov	x0, x24
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x26, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	cbz	w28, L9c840
	mov	x0, x24
	bl	imp_objc_release
L9c840:
	cbz	w27, L9c864
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L9c864:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #3473408  // str "\u041f\u043e\u0438\u0441\u043a \u0444\u0443\u043d\u043a\u0446\u0438\u0439"
	add	x0, x0, #1728
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #2960]  // sel search
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #2424]  // sel setPlaceholder:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release

// @function 9c910   
sub_9c910:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x8, #3719168
	ldr	x20, [x8, #2728]
	add	x23, x0, #32
	mov	x0, x23
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3473408  // str "\u041d\u0430\u0441\u044b\u0449\u0435\u043d\u043d\u043e\u0441\u0442\u044c \u0430\u043a\u0446\u0435\u043d\u0442\u0430"
	add	x0, x0, #1856
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3719168
	ldr	x0, [x8, #2640]
	adrp	x8, #3702784
	ldr	x1, [x8, #504]  // sel accentSaturation
	bl	imp_objc_msgSend
	mov	x8, #4636737291354636288
	fmov	d1, x8
	fmul	d0, d0, d1
	fcvt	s8, d0
	adrp	x8, #3342336
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1851392
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #232
	nop
	adrp	x9, #3411968
	add	x9, x9, #1312
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x22, x8, #32
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_copyWeak
	adrp	x8, #3706880
	ldr	x1, [x8, #808]  // sel showSliderFrom:title:min:max:step:value:format:onChange:
	adrp	x4, #3411968
	add	x4, x4, #1280
	mov	w8, #1128792064
	fmov	s1, w8
	fmov	s2, #10.00000000
	fmov	s0, wzr
	add	x5, sp, #8
	mov	x0, x20
	mov	x2, x19
	mov	x3, x21
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #128
	ret
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9ca44   
sub_9ca44:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3719168
	ldr	x0, [x8, #2632]
	fcvt	d0, s0
	adrp	x8, #3698688
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #3473408  // str "%.0f%%"
	add	x2, x2, #1888
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #16]
	add	sp, sp, #32
	ret

// @function 9ca80   
sub_9ca80:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x19, x0
	adrp	x8, #3719168
	ldr	x0, [x8, #2568]
	adrp	x8, #3694592
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3719168
	ldr	x0, [x8, #2576]
	fcvt	d0, s8
	mov	x8, #4636737291354636288
	fmov	d1, x8
	adrp	x8, #3694592
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	fdiv	d0, d0, d1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3436544  // str "accent.saturation"
	add	x3, x3, #1568
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x19, x19, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #3040]  // sel applyChrome
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_release

// @function 9cb6c   
sub_9cb6c:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x0
	adrp	x8, #3719168
	ldr	x0, [x8, #2784]
	adrp	x8, #3694592
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x21, #0
	add	x20, x20, #32
	adrp	x8, #3706880
	ldr	x22, [x8, #832]  // sel plusPreviewImage:
	adrp	x8, #3694592
	ldr	x23, [x8, #3936]  // sel addObject:
L9cbc8:
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x24, x0
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, #4
	b.ne	L9cbc8
	adrp	x8, #3719168
	ldr	x23, [x8, #2728]
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x0, #3469312  // str "\u041a\u043d\u043e\u043f\u043a\u0430 \u00ab+\u00bb"
	add	x0, x0, #1952
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x24, x0
	adrp	x8, #3706880
	ldr	x1, [x8, #840]  // sel plusModeNames
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3719168
	ldr	x0, [x8, #2568]
	adrp	x8, #3694592
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3469312  // str "tabbar.plus"
	add	x2, x2, #1984
	bl	imp_objc_msgSend
	mov	x28, x0
	adrp	x8, #3342336
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1851392
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #192
	nop
	adrp	x9, #3346432
	add	x9, x9, #560
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x26, x8, #32
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_copyWeak
	adrp	x8, #3706880
	ldr	x1, [x8, #848]  // sel showOptionsFrom:title:options:images:selected:onPick:
	add	x7, sp, #8
	mov	x0, x23
	mov	x2, x21
	mov	x3, x22
	mov	x4, x25
	mov	x5, x19
	mov	x6, x28
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9cd78   
sub_9cd78:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3719168
	ldr	x0, [x8, #2568]
	adrp	x8, #3694592
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3469312  // str "tabbar.plus"
	add	x3, x3, #1984
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9cdfc   
sub_9cdfc:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	adrp	x8, #3719168
	ldr	x21, [x8, #2728]
	add	x26, x0, #32
	mov	x0, x26
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3473408  // str "\u0421\u0442\u043e\u0440\u043e\u043d\u0430 \u0430\u0432\u0430\u0442\u0430\u0440\u043a\u0438"
	add	x0, x0, #2336
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x26
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3706880
	ldr	x1, [x8, #856]  // sel avatarSideNames
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	bl	imp_objc_loadWeakRetained
	mov	x25, x0
	adrp	x8, #3706880
	ldr	x1, [x8, #864]  // sel avatarSide
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x8, #3342336
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1851392
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #184
	nop
	adrp	x9, #3346432
	add	x9, x9, #560
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x24, x8, #32
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_copyWeak
	adrp	x8, #3698688
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	add	x7, sp, #8
	mov	x0, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x23
	mov	x5, #0
	mov	x6, x27
	bl	imp_objc_msgSend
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
	mov	x0, x24
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9cf5c   
sub_9cf5c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3719168
	ldr	x0, [x8, #2568]
	adrp	x8, #3694592
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3436544  // str "profile.avatarSide"
	add	x3, x3, #896
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9cfe0   
sub_9cfe0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3706880
	ldr	x1, [x8, #896]  // sel pickSponsors
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9d014   
sub_9d014:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #904]  // sel editSponsorWords
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9d048   
sub_9d048:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #920]  // sel editSponsorPhrases
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9d07c   
sub_9d07c:
	sub	sp, sp, #416
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	str	x0, [sp, #8]
	adrp	x8, #3338240
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x20, #3715072
	ldr	x0, [x20, #2576]
	adrp	x8, #3690496
	ldr	x21, [x8, #2736]  // sel numberWithInt:
	mov	x1, x21
	mov	w2, #10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-128]
	ldr	x0, [x20, #2576]
	mov	x1, x21
	mov	w2, #15
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stur	x0, [x29, #-120]
	ldr	x0, [x20, #2576]
	mov	x1, x21
	mov	w2, #20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-112]
	ldr	x0, [x20, #2576]
	mov	x1, x21
	mov	w2, #30
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-104]
	adrp	x8, #3715072
	ldr	x0, [x8, #2592]
	adrp	x8, #3690496
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #128
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3715072
	ldr	x0, [x8, #2784]
	adrp	x8, #3690496
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	mov	x0, x24
	bl	imp_objc_retain
	adrp	x8, #3690496
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #144
	stp	x1, x0, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L9d2bc
	mov	x23, x0
	ldr	x8, [sp, #96]
	ldr	x21, [x8]
L9d1e4:
	mov	x19, #0
	adrp	x8, #3690496
	ldr	x25, [x8, #2824]  // sel integerValue
	adrp	x8, #3694592
	ldr	x26, [x8, #352]  // sel stringWithFormat:
	adrp	x8, #3690496
	ldr	x27, [x8, #3936]  // sel addObject:
L9d200:
	mov	x24, x28
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L9d21c
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
L9d21c:
	ldr	x8, [sp, #88]
	ldr	x28, [x8, x19, lsl #3]
	adrp	x8, #3715072
	ldr	x20, [x8, #2632]
	adrp	x0, #3469312  // str "%ld \u0441"
	add	x0, x0, #3744
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x0, [sp]
	mov	x0, x20
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x28, x24
	mov	x0, x24
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x23
	b.lo	L9d200
	add	x2, sp, #80
	add	x3, sp, #144
	ldp	x1, x0, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L9d1e4
L9d2bc:
	ldr	x19, [sp, #24]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3715072
	ldr	x22, [x8, #2576]
	ldr	x8, [sp, #8]
	add	x20, x8, #32
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x23, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #936]  // sel sponsorPhraseStep
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #3840]  // sel indexOfObject:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3715072
	ldr	x25, [x8, #2728]
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x0, #3469312  // str "\u041f\u0440\u043e\u043f\u0443\u0441\u043a \u043f\u043e\u0441\u043b\u0435 \u0444\u0440\u0430\u0437\u044b"
	add	x0, x0, #3712
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x8, #9223372036854775807
	cmp	x24, x8
	csinc	x26, x24, xzr, ne
	adrp	x8, #3338240
	ldr	x8, [x8, #768]
	str	x8, [sp, #32]
	adrp	x8, #1847296
	ldr	d0, [x8, #1600]
	str	d0, [sp, #40]
	adr	x8, #228
	nop
	adrp	x9, #3342336
	add	x9, x9, #336
	stp	x8, x9, [sp, #48]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #64]
	add	x8, sp, #32
	add	x24, x8, #40
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_copyWeak
	adrp	x8, #3694592
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	add	x7, sp, #32
	mov	x0, x25
	mov	x2, x22
	mov	x3, x23
	mov	x4, x28
	mov	x5, #0
	mov	x6, x26
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3338240
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L9d450
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	add	sp, sp, #416
	ret
L9d450:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9d46c   
sub_9d46c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3715072
	ldr	x0, [x8, #2568]
	adrp	x8, #3690496
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, #32]
	adrp	x8, #3690496
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3469312  // str "sponsor.phraseSkip"
	add	x3, x3, #3776
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x20, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9d528   
sub_9d528:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	adrp	x8, #3338240
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	adrp	x8, #3715072
	ldr	x21, [x8, #2728]
	add	x23, x0, #32
	mov	x0, x23
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3469312  // str "\u0424\u043e\u0440\u043c\u0430\u0442 \u0434\u0430\u0442\u044b"
	add	x0, x0, #3904
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3469312  // str "\u0421\u043a\u043e\u043b\u044c\u043a\u043e \u043d\u0430\u0437\u0430\u0434 \u00b7 \u00ab21 \u0447\u0430\u0441\u00bb"
	add	x0, x0, #4064
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #40]
	adrp	x0, #3473408  // str "\u0414\u0430\u0442\u0430 \u00b7 \u00ab21.11.26\u00bb"
	add	x0, x0, #0
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #48]
	adrp	x8, #3715072
	ldr	x0, [x8, #2592]
	adrp	x8, #3690496
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #40
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3715072
	ldr	x0, [x8, #2568]
	adrp	x8, #3690496
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3469312  // str "videoMeta.format"
	add	x2, x2, #3968
	bl	imp_objc_msgSend
	cmp	x0, #1
	cset	w28, eq
	adrp	x8, #3338240
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1847296
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #220
	nop
	adrp	x9, #3342336
	add	x9, x9, #560
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x26, x8, #32
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_copyWeak
	adrp	x8, #3694592
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	mov	x7, sp
	mov	x0, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x25
	mov	x5, #0
	mov	x6, x28
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_destroyWeak
	ldr	x8, [sp, #56]
	adrp	x9, #3338240
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L9d6fc
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret
L9d6fc:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9d718   
sub_9d718:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x1
	mov	x20, x0
	adrp	x23, #3715072
	ldr	x0, [x23, #2568]
	adrp	x8, #3690496
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3469312  // str "videoMeta.format"
	add	x3, x3, #3968
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x23, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3432448  // str "feature.videoMeta"
	add	x3, x3, #1696
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 9d7e0   
sub_9d7e0:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	add	x22, x0, #32
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3715072
	ldr	x0, [x8, #2568]
	adrp	x8, #3690496
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3465216  // str "feed.scrollAnim"
	add	x2, x2, #1920
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #3338240
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1847296
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #128
	nop
	adrp	x9, #3342336
	add	x9, x9, #560
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x21, x8, #32
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_copyWeak
	add	x2, sp, #8
	mov	x0, x19
	mov	x1, x23
	bl	sub_f208
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9d8d8   
sub_9d8d8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3715072
	ldr	x0, [x8, #2568]
	adrp	x8, #3690496
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3465216  // str "feed.scrollAnim"
	add	x3, x3, #1920
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9d95c   
sub_9d95c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #952]  // sel editHashtags
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9d990   
sub_9d990:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3473408  // str "\u0421\u043a\u0440\u044b\u0442\u044b\u0435 \u0430\u0432\u0442\u043e\u0440\u044b \u0447\u0435\u0440\u0435\u0437 \u043f\u0440\u043e\u0431\u0435\u043b"
	add	x0, x0, #992
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #968]  // sel editHandles:title:
	adrp	x2, #3473408  // str "feed.blockedAuthors"
	add	x2, x2, #960
	mov	x0, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9d9f4   
sub_9d9f4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	adrp	x8, #3715072
	ldr	x0, [x8, #2568]
	adrp	x8, #3690496
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3440640  // str "inbox.m3"
	add	x3, x3, #1216
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9da4c   
sub_9da4c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #976]  // sel pickCommentBackground
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9da80   
sub_9da80:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	sub_179818
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9daac   
sub_9daac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	adrp	x8, #3715072
	ldr	x0, [x8, #2568]
	adrp	x8, #3690496
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3440640  // str "camera.colorFlash"
	add	x3, x3, #1120
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9db04   
sub_9db04:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x8, #3715072
	ldr	x20, [x8, #2728]
	add	x24, x0, #32
	mov	x0, x24
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3473408  // str "\u0421\u043a\u0440\u0443\u0433\u043b\u0435\u043d\u0438\u0435 \u043e\u0431\u043b\u043e\u0436\u0435\u043a"
	add	x0, x0, #2656
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #984]  // sel coverRadius
	bl	imp_objc_msgSend
	fcvt	s8, d0
	adrp	x8, #3338240
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1847296
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #236
	nop
	adrp	x9, #3407872
	add	x9, x9, #1312
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x23, x8, #32
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_copyWeak
	adrp	x8, #3702784
	ldr	x1, [x8, #808]  // sel showSliderFrom:title:min:max:step:value:format:onChange:
	adrp	x4, #3407872
	add	x4, x4, #1424
	fmov	s0, #4.00000000
	fmov	s1, #24.00000000
	fmov	s2, #1.00000000
	add	x5, sp, #8
	mov	x0, x20
	mov	x2, x19
	mov	x3, x21
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #128
	ret
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9dc34   
sub_9dc34:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3715072
	ldr	x0, [x8, #2632]
	fcvt	d0, s0
	adrp	x8, #3694592
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #3473408  // str "%.0f pt"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #16]
	add	sp, sp, #32
	ret

// @function 9dc70   
sub_9dc70:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v8.16b, v0.16b
	mov	x19, x0
	adrp	x23, #3715072
	ldr	x0, [x23, #2568]
	adrp	x8, #3690496
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3715072
	ldr	x0, [x8, #2576]
	adrp	x8, #3702784
	ldr	x1, [x8, #992]  // sel numberWithFloat:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3432448  // str "covers.radius"
	add	x3, x3, #1760
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3432448  // str "feature.roundCovers"
	add	x3, x3, #1728
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release

// @function 9dd70   
sub_9dd70:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #1008]  // sel pickGhostKinds
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9dda4   
sub_9dda4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x1, [x8, #1016]  // sel editAppLock
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9ddd8   
sub_9ddd8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	adrp	x22, #3715072
	ldr	x0, [x22, #2568]
	adrp	x8, #3690496
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3715072
	ldr	x0, [x8, #2576]
	adrp	x8, #3690496
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3436544  // str "privacy.autoReports"
	add	x3, x3, #2528
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x22, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3440640  // str "reports.asked"
	add	x3, x3, #96
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9dea4   
sub_9dea4:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x0
	adrp	x8, #3715072
	ldr	x22, [x8, #2728]
	add	x23, x0, #40
	mov	x0, x23
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3473408  // str "\u0427\u0430\u0441\u0442\u0438\u0446\u044b"
	add	x0, x0, #3616
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x24, [x21, #32]
	ldr	x25, [x21, #48]
	adrp	x8, #3338240
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1847296
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #156
	nop
	adrp	x9, #3342336
	add	x9, x9, #560
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x21, x8, #32
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_copyWeak
	adrp	x8, #3694592
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	add	x7, sp, #8
	mov	x0, x22
	mov	x2, x19
	mov	x3, x20
	mov	x4, x24
	mov	x5, #0
	mov	x6, x25
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9dfb0   
sub_9dfb0:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	cmp	x1, #4
	b.ne	L9e050
	add	x21, x19, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3338240
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1847296
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #228
	nop
	adrp	x9, #3403776
	add	x9, x9, #1488
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x20, x8, #32
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_copyWeak
	add	x1, sp, #8
	mov	x0, x19
	bl	sub_1d0784
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret
L9e050:
	mov	x20, x1
	adrp	x8, #3710976
	ldr	x0, [x8, #2568]
	adrp	x8, #3686400
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3686400
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3436544  // str "particles.kind"
	add	x3, x3, #2400
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	b	imp_objc_release
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9e0dc   
sub_9e0dc:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L9e304
	adrp	x8, #3690496
	ldr	x22, [x8, #696]  // sel size
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d8, d1
	fcsel	d0, d1, d8, mi
	mov	x8, #4634204016564240384
	fmov	d1, x8
	fdiv	d0, d1, d0
	fmov	d8, #1.00000000
	fmin	d9, d0, d8
	adrp	x8, #3710976
	ldr	x0, [x8, #2936]
	adrp	x8, #3690496
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3690496
	ldr	x1, [x8, #712]  // sel setScale:
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3710976
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fmul	d8, d9, d0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fmul	d1, d9, d1
	adrp	x8, #3690496
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	x0, x23
	mov	v0.16b, v8.16b
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #3334144
	ldr	x8, [x8, #760]
	str	x8, [sp]
	adrp	x8, #1843200
	ldr	d0, [x8, #1776]
	str	d0, [sp, #8]
	adr	x8, #304
	nop
	adrp	x9, #3334144
	add	x9, x9, #2992
	stp	x8, x9, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	str	d9, [sp, #40]
	adrp	x8, #3690496
	ldr	x1, [x8, #744]  // sel imageWithActions:
	mov	x2, sp
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_UIImagePNGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_1e8f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #1992]  // sel writeToURL:atomically:
	mov	x0, x23
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3710976
	ldr	x0, [x8, #2568]
	adrp	x8, #3686400
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3686400
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3436544  // str "particles.kind"
	add	x3, x3, #2400
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L9e304:
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #128
	b	imp_objc_release

// @function 9e324   
sub_9e324:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x20, [x0, #32]
	adrp	x8, #3690496
	ldr	x21, [x8, #696]  // sel size
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d1, [x19, #40]
	fmul	d8, d0, d1
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	fmul	d3, d1, d0
	adrp	x8, #3690496
	ldr	x1, [x8, #736]  // sel drawInRect:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	mov	v2.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_msgSend

// @function 9e39c   
sub_9e39c:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x0
	adrp	x8, #3710976
	ldr	x22, [x8, #2728]
	add	x23, x0, #40
	mov	x0, x23
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3469312  // str "\u0413\u0434\u0435 \u043f\u0430\u0434\u0430\u044e\u0442 \u0447\u0430\u0441\u0442\u0438\u0446\u044b"
	add	x0, x0, #3744
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x24, [x21, #32]
	ldr	x25, [x21, #48]
	adrp	x8, #3334144
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1843200
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #156
	nop
	adrp	x9, #3338240
	add	x9, x9, #560
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x21, x8, #32
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_copyWeak
	adrp	x8, #3690496
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	add	x7, sp, #8
	mov	x0, x22
	mov	x2, x19
	mov	x3, x20
	mov	x4, x24
	mov	x5, #0
	mov	x6, x25
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9e4a8   
sub_9e4a8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3710976
	ldr	x0, [x8, #2568]
	adrp	x8, #3686400
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3686400
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3436544  // str "particles.where"
	add	x3, x3, #2432
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9e52c   
sub_9e52c:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	adrp	x8, #3710976
	ldr	x21, [x8, #2728]
	add	x23, x0, #32
	mov	x0, x23
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3457024  // str "\u0410\u043d\u0438\u043c\u0430\u0446\u0438\u044f \u043f\u0435\u0447\u0430\u0442\u0438"
	add	x0, x0, #4064
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #1048]  // sel typingNames
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3710976
	ldr	x0, [x8, #2568]
	adrp	x8, #3686400
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3686400
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3428352  // str "typing.style"
	add	x2, x2, #704
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x8, #3334144
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1843200
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #184
	nop
	adrp	x9, #3338240
	add	x9, x9, #560
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x25, x8, #32
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_copyWeak
	adrp	x8, #3690496
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	add	x7, sp, #8
	mov	x0, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x24
	mov	x5, #0
	mov	x6, x27
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9e6a8   
sub_9e6a8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3710976
	ldr	x0, [x8, #2568]
	adrp	x8, #3686400
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3686400
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3428352  // str "typing.style"
	add	x3, x3, #704
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9e72c   
sub_9e72c:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x8, #3710976
	ldr	x20, [x8, #2728]
	add	x24, x0, #32
	mov	x0, x24
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3469312  // str "\u0421\u043a\u043e\u0440\u043e\u0441\u0442\u044c \u0430\u043d\u0438\u043c\u0430\u0446\u0438\u0438"
	add	x0, x0, #3904
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #1056]  // sel typingSpeed
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #3334144
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1843200
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #236
	nop
	adrp	x9, #3403776
	add	x9, x9, #1312
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x23, x8, #32
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_copyWeak
	adrp	x8, #3698688
	ldr	x1, [x8, #808]  // sel showSliderFrom:title:min:max:step:value:format:onChange:
	adrp	x4, #3403776
	add	x4, x4, #1536
	fmov	s0, #0.50000000
	fmov	s1, #2.00000000
	fmov	s2, #0.25000000
	add	x5, sp, #8
	mov	x0, x20
	mov	x2, x19
	mov	x3, x21
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #128
	ret
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9e85c   
sub_9e85c:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3710976
	ldr	x0, [x8, #2632]
	fcvt	d0, s0
	adrp	x8, #3690496
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #3469312  // str "%.2g\u00d7"
	add	x2, x2, #3872
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #16]
	add	sp, sp, #32
	ret

// @function 9e898   
sub_9e898:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x19, x0
	adrp	x8, #3710976
	ldr	x0, [x8, #2568]
	adrp	x8, #3686400
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3710976
	ldr	x0, [x8, #2576]
	adrp	x8, #3698688
	ldr	x1, [x8, #992]  // sel numberWithFloat:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3686400
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3428352  // str "typing.speed"
	add	x3, x3, #736
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_release

// @function 9e954   
sub_9e954:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	adrp	x8, #3710976
	ldr	x21, [x8, #2728]
	add	x26, x0, #32
	mov	x0, x26
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3469312  // str "\u0423\u0434\u0430\u043b\u0435\u043d\u0438\u0435 \u0442\u0435\u043a\u0441\u0442\u0430"
	add	x0, x0, #3968
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x26
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #1064]  // sel typingDeleteNames
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	bl	imp_objc_loadWeakRetained
	mov	x25, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #1072]  // sel typingDeleteMode
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x8, #3334144
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1843200
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #184
	nop
	adrp	x9, #3338240
	add	x9, x9, #560
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x24, x8, #32
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_copyWeak
	adrp	x8, #3690496
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	add	x7, sp, #8
	mov	x0, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x23
	mov	x5, #0
	mov	x6, x27
	bl	imp_objc_msgSend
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
	mov	x0, x24
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9eab4   
sub_9eab4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3710976
	ldr	x0, [x8, #2568]
	adrp	x8, #3686400
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3686400
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3428352  // str "typing.delete"
	add	x3, x3, #928
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9eb38   
sub_9eb38:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	adrp	x8, #3710976
	ldr	x0, [x8, #2784]
	adrp	x8, #3686400
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_157a54
	cmp	w0, #1
	b.lt	L9ebcc
	mov	w21, #0
	adrp	x8, #3686400
	ldr	x22, [x8, #3936]  // sel addObject:
L9eb90:
	mov	x0, x21
	bl	sub_157a5c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	w21, w21, #1
	bl	sub_157a54
	cmp	w21, w0
	b.lt	L9eb90
L9ebcc:
	adrp	x8, #3686400
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L9ecd0
	adrp	x8, #3710976
	ldr	x21, [x8, #2728]
	add	x25, x20, #32
	mov	x0, x25
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x0, #3473408  // str "\u0421\u0442\u0440\u0430\u043d\u0430"
	add	x0, x0, #32
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3710976
	ldr	x0, [x8, #2568]
	adrp	x8, #3686400
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3686400
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3428352  // str "region.index"
	add	x2, x2, #3424
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #3334144
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1843200
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #172
	nop
	adrp	x9, #3338240
	add	x9, x9, #560
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x24, x8, #32
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_copyWeak
	adrp	x8, #3690496
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	add	x7, sp, #8
	mov	x0, x21
	mov	x2, x20
	mov	x3, x22
	mov	x4, x19
	mov	x5, #0
	mov	x6, x26
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
L9ecd0:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9ed0c   
sub_9ed0c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3710976
	ldr	x0, [x8, #2568]
	adrp	x8, #3686400
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3686400
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3428352  // str "region.index"
	add	x3, x3, #3424
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9ed90   
sub_9ed90:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #1104]  // sel showStreakPeople
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9edc4   
sub_9edc4:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #3710976
	ldr	x21, [x8, #3664]
	add	x22, x0, #32
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3334144
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1843200
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #124
	nop
	adrp	x9, #3334144
	add	x9, x9, #2176
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x20, x8, #32
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_copyWeak
	adrp	x8, #3698688
	ldr	x1, [x8, #1112]  // sel showFrom:done:
	add	x3, sp, #8
	mov	x0, x21
	mov	x2, x19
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

// @function 9ee84   
sub_9ee84:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9eeb8   
sub_9eeb8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #1128]  // sel pickStreakContent
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9eeec   
sub_9eeec:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3710976
	ldr	x0, [x8, #2608]
	adrp	x8, #3686400
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #1136]  // sel sendTestMessageFrom:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9ef54   
sub_9ef54:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #1152]  // sel showStreakJournal
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9ef88   
sub_9ef88:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x8, #3710976
	ldr	x20, [x8, #2728]
	add	x24, x0, #32
	mov	x0, x24
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3473408  // str "\u0421\u0435\u043a\u0443\u043d\u0434 \u043d\u0430 \u043e\u0431\u043e\u0440\u043e\u0442"
	add	x0, x0, #896
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3698688
	ldr	x1, [x8, #1176]  // sel spinSeconds
	bl	imp_objc_msgSend
	fcvt	s8, d0
	adrp	x8, #3334144
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1843200
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #304
	nop
	adrp	x9, #3399680
	add	x9, x9, #1312
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x23, x8, #32
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_copyWeak
	adrp	x8, #3694592
	ldr	x1, [x8, #808]  // sel showSliderFrom:title:min:max:step:value:format:onChange:
	adrp	x4, #3399680
	add	x4, x4, #1568
	fmov	s0, #2.00000000
	fmov	s1, #30.00000000
	fmov	s2, #1.00000000
	add	x5, sp, #8
	mov	x0, x20
	mov	x2, x19
	mov	x3, x21
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #128
	ret
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9f0b8   
sub_9f0b8:
	sub	sp, sp, #64
	stp	d9, d8, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	adrp	x8, #3706880
	ldr	x19, [x8, #2632]
	adrp	x0, #3469312  // str "%.0f \u0441"
	add	x0, x0, #928
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fcvt	d0, s8
	adrp	x8, #3686400
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_autoreleaseReturnValue

// @function 9f138   
sub_9f138:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x19, x0
	adrp	x8, #3706880
	ldr	x0, [x8, #2568]
	adrp	x8, #3682304
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3706880
	ldr	x0, [x8, #2576]
	adrp	x8, #3694592
	ldr	x1, [x8, #992]  // sel numberWithFloat:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3682304
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3424256  // str "avatar.spinSpeed"
	add	x3, x3, #2720
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_release

// @function 9f1f4   
sub_9f1f4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3682304
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L9f244
	adrp	x8, #3682304
	ldr	x20, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3440640  // str "catears"
	add	x2, x2, #1088
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L9f250
	adrp	x0, #3440640  // str "\u041a\u043e\u0448\u0430\u0447\u044c\u0438 \u0443\u0448\u043a\u0438"
	add	x0, x0, #1120
	b	L9f2c4
L9f244:
	adrp	x0, #3465216  // str "\u043d\u0435\u0442"
	add	x0, x0, #1440
	b	L9f2c4
L9f250:
	adrp	x2, #3440640  // str "catears2"
	add	x2, x2, #1152
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L9f274
	adrp	x0, #3440640  // str "\u041a\u043e\u0448\u0430\u0447\u044c\u0438 \u0443\u0448\u043a\u0438 \u00b7 \u0442\u0451\u043c\u043d\u044b\u0435"
	add	x0, x0, #1184
	b	L9f2c4
L9f274:
	adrp	x2, #3440640  // str "tilkayo"
	add	x2, x2, #1216
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L9f298
	adrp	x0, #3440640  // str "\u0422\u0438\u043b\u044c\u043a\u0430\u0439\u043e-\u043a\u043e\u043d\u0430\u0442\u0430"
	add	x0, x0, #1248
	b	L9f2c4
L9f298:
	adrp	x2, #3440640  // str "lace"
	add	x2, x2, #1280
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3481600  // str "\u0410\u043d\u0433\u0435\u043b\u044c\u0441\u043a\u043e\u0435 \u0441\u0432\u0435\u0447\u0435\u043d\u0438\u0435"
	add	x8, x8, #3552
	adrp	x9, #3440640  // str "\u041a\u0440\u0443\u0436\u0435\u0432\u043e"
	add	x9, x9, #1312
	cmp	w0, #0
	csel	x0, x9, x8, ne
L9f2c4:
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 9f2ec   
sub_9f2ec:
	sub	sp, sp, #384
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	mov	x20, x0
	adrp	x8, #3330048
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x19, #3706880
	ldr	x0, [x19, #2928]
	adrp	x8, #3682304
	ldr	x23, [x8, #2720]  // sel shared
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, #2928]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3686400
	ldr	x25, [x8, #688]  // sel currentUID
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3686400
	ldr	x1, [x8, #2728]  // sel framesForUID:
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3682304
	ldr	x21, [x8, #3520]  // sel count
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L9f4c0
	str	x25, [sp, #16]
	str	x21, [sp]
	adrp	x8, #3706880
	ldr	x0, [x8, #2784]
	adrp	x8, #3682304
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	str	x19, [sp, #8]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3682304
	ldr	x26, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #144
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x20, [sp, #24]
	cbz	x0, L9f568
	mov	x28, x0
	ldr	x8, [sp, #96]
	ldr	x19, [x8]
	adrp	x24, #3682304
L9f440:
	mov	x25, #0
	ldr	x27, [x24, #3936]
L9f448:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L9f460
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L9f460:
	ldr	x8, [sp, #88]
	ldr	x0, [x8, x25, lsl #3]
	bl	sub_9f1f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x25, x28
	b.lo	L9f448
	add	x2, sp, #80
	add	x3, sp, #144
	mov	x0, x22
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L9f440
	b	L9f570
L9f4c0:
	adrp	x8, #3706880
	ldr	x20, [x8, #3552]
	nop
	ldr	x0, [x8, #2664]
	adrp	x8, #3682304
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #3428352  // str "sparkles"
	add	x2, x2, #640
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3469312  // str "\u0423 \u0432\u0430\u0441 \u043d\u0435\u0442 \u0440\u0430\u043c\u043e\u043a"
	add	x0, x0, #992
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3469312  // str "\u0420\u0430\u043c\u043a\u0438 \u0432\u044b\u0434\u0430\u044e\u0442\u0441\u044f \u0447\u0435\u0440\u0435\u0437 \u0431\u043e\u0442\u0430 @SkyTok_Robot \u0438 \u0430\u0434\u043c\u0438\u043d-\u043f\u0430\u043d\u0435\u043b\u044c."
	add	x0, x0, #1024
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3330048
	ldr	x8, [x8, #776]
	ldr	x6, [x8]
	adrp	x8, #3690496
	ldr	x1, [x8, #1328]  // sel showWithIcon:tint:title:body:details:
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	mov	x4, x22
	mov	x5, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L9f730
L9f568:
	adrp	x8, #3682304
	ldr	x27, [x8, #3936]  // sel addObject:
L9f570:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #3469312  // str "\u0411\u0435\u0437 \u0440\u0430\u043c\u043a\u0438"
	add	x0, x0, #1056
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x19, #3706880
	ldr	x0, [x19, #2928]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, #2928]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #3952]  // sel frameIDForUID:
	mov	x0, x20
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x23, L9f644
	adrp	x8, #3686400
	ldr	x1, [x8, #3840]  // sel indexOfObject:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	b	L9f650
L9f644:
	mov	x0, x22
	ldr	x1, [sp]
	bl	imp_objc_msgSend
L9f650:
	mov	x24, x0
	ldr	x9, [sp, #24]
	adrp	x8, #3706880
	ldr	x26, [x8, #2728]
	add	x27, x9, #32
	mov	x0, x27
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x0, #3469312  // str "\u0412\u0430\u0448\u0438 \u0440\u0430\u043c\u043a\u0438"
	add	x0, x0, #1088
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3330048
	ldr	x8, [x8, #768]
	str	x8, [sp, #32]
	adrp	x8, #1839104
	ldr	d0, [x8, #1600]
	str	d0, [sp, #40]
	adr	x8, #236
	nop
	adrp	x9, #3334144
	add	x9, x9, #336
	stp	x8, x9, [sp, #48]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #64]
	add	x8, sp, #32
	add	x22, x8, #40
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_copyWeak
	adrp	x8, #3686400
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	add	x7, sp, #32
	mov	x0, x26
	mov	x2, x20
	mov	x3, x25
	mov	x4, x21
	mov	x5, #0
	mov	x6, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x19, [sp, #8]
L9f730:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3330048
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L9f770
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	add	sp, sp, #384
	ret
L9f770:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9f78c   
sub_9f78c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x1
	mov	x19, x0
	adrp	x8, #3706880
	ldr	x0, [x8, #2568]
	adrp	x8, #3682304
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, #32]
	adrp	x8, #3682304
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, x21
	b.le	L9f824
	ldr	x0, [x19, #32]
	adrp	x8, #3682304
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3682304
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3469312  // str "avatar.frameID"
	add	x3, x3, #1152
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	L9f844
L9f824:
	adrp	x8, #3682304
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x2, #3469312  // str "none"
	add	x2, x2, #1120
	adrp	x3, #3469312  // str "avatar.frameID"
	add	x3, x3, #1152
	mov	x0, x20
	bl	imp_objc_msgSend
L9f844:
	mov	x0, x20
	bl	imp_objc_release
	bl	sub_21c4cc
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9f87c   
sub_9f87c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #1192]  // sel pickCustomIconImage
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9f8b0   
sub_9f8b0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #3706880
	ldr	x19, [x8, #2728]
	add	x20, x0, #32
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x0, #3469312  // str "\u0420\u0430\u0437\u043c\u0435\u0440 \u0448\u0440\u0438\u0444\u0442\u0430"
	add	x0, x0, #1344
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #1224]  // sel fontScalePct
	bl	imp_objc_msgSend
	scvtf	s3, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #808]  // sel showSliderFrom:title:min:max:step:value:format:onChange:
	adrp	x4, #3399680
	add	x4, x4, #1600
	adrp	x5, #3399680
	add	x5, x5, #1664
	mov	w8, #1117782016
	fmov	s0, w8
	mov	w8, #1125515264
	fmov	s1, w8
	fmov	s2, #5.00000000
	mov	x0, x19
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 9f96c   
sub_9f96c:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3706880
	ldr	x0, [x8, #2632]
	fcvt	d0, s0
	adrp	x8, #3686400
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #3461120  // str "%.0f%%"
	add	x2, x2, #1888
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #16]
	add	sp, sp, #32
	ret

// @function 9f9a8   
sub_9f9a8:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	adrp	x21, #3706880
	ldr	x0, [x21, #2568]
	adrp	x8, #3682304
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fcvtas	x2, s8
	adrp	x8, #3682304
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3424256  // str "font.scalePct"
	add	x3, x3, #3072
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3682304
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3424256  // str "feature.globalFont"
	add	x3, x3, #3040
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_release

// @function 9fa4c   
sub_9fa4c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #1240]  // sel pickEmojiFont
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9fa80   
sub_9fa80:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #1248]  // sel importFont
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9fab4   
sub_9fab4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #3888]  // sel relaunchApp
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9fae8   
sub_9fae8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x1, [x8, #1256]  // sel showTopTabsPicker
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9fb1c   
sub_9fb1c:
	b	sub_1dda98

// @function 9fb20   
sub_9fb20:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	add	x21, x0, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3330048
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1839104
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #112
	nop
	adrp	x9, #3399680
	add	x9, x9, #1488
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x20, x8, #32
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_copyWeak
	add	x1, sp, #8
	mov	x0, x19
	bl	sub_1d0784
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

// @function 9fbcc   
sub_9fbcc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	cbz	x1, L9fbe8
	mov	x0, x1
	bl	sub_1df500
L9fbe8:
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9fc10   
sub_9fc10:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	add	x21, x0, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3330048
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1839104
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #112
	nop
	adrp	x9, #3334144
	add	x9, x9, #288
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x20, x8, #32
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_copyWeak
	add	x1, sp, #8
	mov	x0, x19
	bl	sub_1dfba4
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

// @function 9fcbc   
sub_9fcbc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9fcf0   
sub_9fcf0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	bl	sub_1df66c
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9fd2c   
sub_9fd2c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3686400
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	adrp	x3, #3399680
	add	x3, x3, #1728
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 9fd6c   
sub_9fd6c:
	b	sub_1dea40

// @function 9fd70   
sub_9fd70:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x0
	adrp	x8, #3706880
	ldr	x22, [x8, #2728]
	add	x23, x0, #40
	mov	x0, x23
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3465216  // str "\u0427\u0430\u0441\u0442\u0438\u0446\u044b"
	add	x0, x0, #3616
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x24, [x21, #32]
	ldr	x25, [x21, #48]
	adrp	x8, #3330048
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1839104
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #156
	nop
	adrp	x9, #3334144
	add	x9, x9, #560
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x21, x8, #32
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_copyWeak
	adrp	x8, #3686400
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	add	x7, sp, #8
	mov	x0, x22
	mov	x2, x19
	mov	x3, x20
	mov	x4, x24
	mov	x5, #0
	mov	x6, x25
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9fe7c   
sub_9fe7c:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x1
	adrp	x22, #3330048
	ldr	x22, [x22, #768]
	str	x22, [sp, #48]
	adrp	x8, #1839104
	ldr	d8, [x8, #1600]
	str	d8, [sp, #56]
	adr	x8, #224
	nop
	adrp	x9, #3395584
	add	x9, x9, #3504
	stp	x8, x9, [sp, #64]
	str	x1, [sp, #88]
	add	x8, sp, #48
	add	x19, x8, #32
	add	x20, x0, #32
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_copyWeak
	cmp	x21, #4
	b.ne	L9ff40
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	str	x22, [sp, #8]
	str	d8, [sp, #16]
	adr	x8, #268
	nop
	adrp	x9, #3399680
	add	x9, x9, #1760
	stp	x8, x9, [sp, #24]
	add	x0, sp, #48
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #40]
	add	x1, sp, #8
	mov	x0, x21
	bl	sub_1d0784
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	b	L9ff50
L9ff40:
	add	x20, sp, #48
	ldr	x8, [sp, #64]
	add	x0, sp, #48
	blr	x8
L9ff50:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #160
	ret
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 9ff90   
sub_9ff90:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3706880
	ldr	x0, [x8, #2568]
	adrp	x8, #3682304
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #40]
	adrp	x8, #3682304
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3432448  // str "particles.kind"
	add	x3, x3, #2400
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
