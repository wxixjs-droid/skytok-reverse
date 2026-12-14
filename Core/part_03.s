// @function 30008   
sub_30008:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	cmp	x1, #200
	cset	w21, ne
	adrp	x8, #4161536
	ldr	x0, [x8, #3240]
	adrp	x8, #4136960
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	lsl	x2, x21, #1
	adrp	x8, #4141056
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3720]  // sel load
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 302a8   
sub_302a8:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #3784704
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	cbz	x1, L303b8
	mov	x20, x1
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cmp	x20, #1
	b.ne	L303d0
	adrp	x8, #3895296  // str "fake"
	add	x10, x8, #96
	adrp	x8, #3883008  // str "kind"
	add	x8, x8, #2688
	adrp	x9, #3895296  // str "screamer"
	add	x9, x9, #128
	str	x8, [sp, #8]
	stp	x9, x10, [sp, #16]
	adrp	x22, #4161536
	ldr	x0, [x22, #2584]
	adrp	x8, #4136960
	ldr	x20, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #16
	add	x3, sp, #8
	mov	x1, x20
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #32]
	ldr	x0, [x22, #2584]
	add	x2, sp, #32
	add	x3, sp, #24
	mov	x1, x20
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3760]  // sel askUses:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #3784704
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L30410
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret
L303b8:
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3752]  // sel pickBadges
	b	L303dc
L303d0:
	adrp	x8, #4141056
	ldr	x1, [x8, #3768]  // sel askText
	mov	x0, x19
L303dc:
	bl	imp_objc_msgSend
	ldr	x8, [sp, #40]
	adrp	x9, #3784704
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L30410
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	b	imp_objc_release
L30410:
	bl	imp___stack_chk_fail

// @function 30c40   
sub_30c40:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x2, x1
	ldp	x20, x0, [x0, #32]
	adrp	x8, #4136960
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4136960
	add	x8, x8, #3936
	adrp	x9, #4141056
	add	x9, x9, #3776
	cmp	w19, #0
	csel	x8, x8, x9, ne
	ldr	x1, [x8]
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 30cb0   
sub_30cb0:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x0
	adrp	x8, #4161536
	ldr	x0, [x8, #3272]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x19, #3883008  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x19, x19, #736
	mov	x0, x19
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3208]  // sel initWithTitle:style:target:action:
	mov	x0, x20
	mov	x2, x24
	mov	w3, #2
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x20, x0
	add	x22, x21, #40
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x25, x0
	adrp	x8, #4141056
	ldr	x23, [x8, #3048]  // sel navigationItem
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3792]  // sel setLeftBarButtonItem:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4161536
	ldr	x24, [x8, #3144]
	mov	x0, x19
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3784704
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2293760
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #276
	nop
	adrp	x9, #3788800
	add	x9, x9, #1104
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x19, x8, #40
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_copyWeak
	ldr	x0, [x21, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x8, #4141056
	ldr	x1, [x8, #3168]  // sel actionWithTitle:image:identifier:handler:
	mov	x5, sp
	mov	x0, x24
	mov	x2, x20
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3808]  // sel leftBarButtonItem
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3816]  // sel setPrimaryAction:
	mov	x2, x21
	bl	imp_objc_msgSend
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
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 30ec4   
sub_30ec4:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #3784704
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	add	x20, x0, #40
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3048]  // sel navigationItem
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3792]  // sel setLeftBarButtonItem:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #4136960
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L30fd8
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3887104  // str "badges"
	add	x8, x8, #3648
	str	x8, [sp, #8]
	ldr	x0, [x19, #32]
	adrp	x8, #4141056
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #16]
	adrp	x8, #4161536
	ldr	x0, [x8, #2584]
	adrp	x8, #4136960
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #16
	add	x3, sp, #8
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3760]  // sel askUses:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L30fd8:
	ldr	x8, [sp, #24]
	adrp	x9, #3784704
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L31004
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret
L31004:
	bl	imp___stack_chk_fail

// @function 3112c   
sub_3112c:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x1
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x21, [x8, #2736]
	adrp	x8, #4132864
	ldr	x22, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	mov	x0, x1
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4132864
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4132864
	ldr	x21, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L312b0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #301
	b.lo	L31208
	adrp	x8, #4136960
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x20
	mov	w2, #300
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x21
L31208:
	mov	x0, #0
	mov	w1, #33792
	movk	w1, #6103, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #3780608
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2289664
	ldr	d0, [x8, #1600]
	adr	x8, #156
	nop
	adrp	x9, #3784704
	add	x9, x9, #1152
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #40
	add	x1, x19, #32
	mov	x0, x22
	bl	imp_objc_copyWeak
	str	x20, [sp, #32]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x1, #3780608
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x21
	bl	imp_dispatch_after
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret
L312b0:
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	b	imp_objc_release

// @function 312cc   
sub_312cc:
	sub	sp, sp, #224
	stp	x28, x27, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x25, x0
	adrp	x8, #3780608
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x8, #4157440
	ldr	x8, [x8, #2728]
	str	x8, [sp, #16]
	add	x24, x0, #40
	mov	x0, x24
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3891200  // str "\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430"
	add	x0, x0, #1504
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3891200  // str "\u0418\u0437 \u0433\u0430\u043b\u0435\u0440\u0435\u0438"
	add	x0, x0, #1536
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #96]
	adrp	x0, #3891200  // str "\u041f\u043e \u0441\u0441\u044b\u043b\u043a\u0435"
	add	x0, x0, #1568
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #104]
	adrp	x0, #3891200  // str "\u0411\u0435\u0437 \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0438"
	add	x0, x0, #1600
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #112]
	adrp	x22, #4157440
	ldr	x0, [x22, #2592]
	adrp	x8, #4132864
	ldr	x28, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #96
	mov	x1, x28
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3878912  // str "photo"
	add	x8, x8, #2080
	adrp	x9, #3891200  // str "link"
	add	x9, x9, #1632
	stp	x8, x9, [sp, #72]
	adrp	x8, #3887104  // str "text.alignleft"
	add	x8, x8, #544
	str	x8, [sp, #88]
	ldr	x0, [x22, #2592]
	add	x2, sp, #72
	mov	x1, x28
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3780608
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	adrp	x8, #2289664
	ldr	d0, [x8, #1600]
	adr	x8, #256
	nop
	str	d0, [sp, #32]
	adrp	x9, #3784704
	add	x9, x9, #336
	stp	x8, x9, [sp, #40]
	ldr	x0, [x25, #32]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	add	x22, sp, #24
	add	x25, x22, #40
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_copyWeak
	adrp	x8, #4136960
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	str	x22, [sp]
	ldr	x0, [sp, #16]
	mov	x2, x19
	mov	x3, x20
	mov	x4, #0
	mov	x5, x27
	mov	x6, x28
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #3780608
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L314ec
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	add	sp, sp, #224
	ret
L314ec:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 31508   
sub_31508:
	sub	sp, sp, #224
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x22, x1
	mov	x21, x0
	adrp	x8, #3780608
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	adrp	x9, #3878912  // str "kind"
	add	x9, x9, #2688
	stur	x8, [x29, #-56]
	adrp	x8, #3878912  // str "text"
	add	x8, x8, #1984
	stp	x8, x8, [x29, #-80]
	stur	x9, [x29, #-88]
	ldr	x8, [x0, #32]
	stur	x8, [x29, #-64]
	adrp	x24, #4157440
	ldr	x0, [x24, #2584]
	adrp	x8, #4132864
	ldr	x20, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #72
	sub	x3, x29, #88
	mov	x1, x20
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4136960
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	cmp	x22, #1
	b.eq	L31630
	cbnz	x22, L316f4
	add	x22, x21, #40
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3780608
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	adrp	x8, #2289664
	ldr	d0, [x8, #1600]
	str	d0, [sp, #64]
	adr	x8, #476
	nop
	adrp	x9, #3780608
	add	x9, x9, #2272
	stp	x8, x9, [sp, #72]
	add	x8, sp, #56
	add	x20, x8, #40
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_copyWeak
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #88]
	add	x1, sp, #56
	mov	x0, x21
	bl	sub_1d0784
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	b	L31758
L31630:
	adrp	x8, #4157440
	ldr	x23, [x8, #2728]
	add	x24, x21, #40
	mov	x0, x24
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x0, #3891200  // str "\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 (https-\u0441\u0441\u044b\u043b\u043a\u0430)"
	add	x0, x0, #1696
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3780608
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2289664
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #1020
	nop
	adrp	x9, #3784704
	add	x9, x9, #608
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	add	x8, sp, #8
	add	x20, x8, #40
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_copyWeak
	adrp	x8, #4132864
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	adrp	x4, #3891200  // str "https://\u2026"
	add	x4, x4, #1728
	add	x6, sp, #8
	mov	x0, x23
	mov	x2, x21
	mov	x3, x22
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #40]
	b	L31754
L316f4:
	add	x0, x21, #40
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3891200  // str "fake"
	add	x8, x8, #96
	str	x8, [sp, #104]
	stur	x19, [x29, #-96]
	ldr	x0, [x24, #2584]
	sub	x2, x29, #96
	add	x3, sp, #104
	mov	x1, x20
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4136960
	ldr	x1, [x8, #3760]  // sel askUses:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
L31754:
	bl	imp_objc_release
L31758:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-56]
	adrp	x9, #3780608
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L31790
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	add	sp, sp, #224
	ret
L31790:
	bl	imp___stack_chk_fail
	b	L31798
L31798:
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 317b0   
sub_317b0:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L31840
	adrp	x8, #3780608
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2289664
	ldr	d0, [x8, #1600]
	adr	x8, #136
	nop
	adrp	x9, #3784704
	add	x9, x9, #1232
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #40
	add	x1, x21, #40
	mov	x0, x20
	bl	imp_objc_copyWeak
	ldr	x0, [x21, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x1, sp
	mov	x0, x19
	bl	sub_21af64
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
L31840:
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

// @function 31874   
sub_31874:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #3780608
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x20, L31934
	ldr	x0, [x21, #32]
	adrp	x8, #4136960
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #3891200  // str "img"
	add	x3, x3, #1664
	mov	x2, x20
	bl	imp_objc_msgSend
	add	x0, x21, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3891200  // str "fake"
	add	x9, x8, #96
	ldr	x8, [x21, #32]
	stp	x9, x8, [sp, #8]
	adrp	x8, #4157440
	ldr	x0, [x8, #2584]
	adrp	x8, #4132864
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #16
	add	x3, sp, #8
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4136960
	ldr	x1, [x8, #3760]  // sel askUses:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	b	L31a20
L31934:
	adrp	x8, #4157440
	ldr	x22, [x8, #2728]
	add	x0, x21, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x0, #3887104  // str "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c"
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3887104  // str "\u041e\u043a"
	add	x0, x0, #224
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #32]
	adrp	x26, #4157440
	ldr	x0, [x26, #2592]
	adrp	x8, #4132864
	ldr	x24, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #32
	mov	x1, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3887104  // str "xmark"
	add	x8, x8, #288
	str	x8, [sp, #24]
	ldr	x0, [x26, #2592]
	add	x2, sp, #24
	mov	x1, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4136960
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3784704
	add	x8, x8, #1200
	str	x8, [sp]
	mov	x0, x22
	mov	x2, x20
	mov	x3, x21
	mov	x4, x19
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
L31a20:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #3780608
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L31a6c
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret
L31a6c:
	bl	imp___stack_chk_fail

// @function 31a70   
sub_31a70:
	ret

// @function 31a74   
sub_31a74:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x1
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x21, [x8, #2736]
	adrp	x8, #4132864
	ldr	x22, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	mov	x0, x1
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4132864
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4136960
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3891200  // str "https://"
	add	x2, x2, #1760
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L31b30
	ldr	x0, [x19, #32]
	adrp	x8, #4136960
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #3891200  // str "img"
	add	x3, x3, #1664
	mov	x2, x20
	bl	imp_objc_msgSend
L31b30:
	mov	x0, #0
	mov	w1, #33792
	movk	w1, #6103, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #3780608
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2289664
	ldr	d0, [x8, #1600]
	adr	x8, #124
	nop
	adrp	x9, #3784704
	add	x9, x9, #1152
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #40
	add	x1, x19, #40
	mov	x0, x22
	bl	imp_objc_copyWeak
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x1, #3780608
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x21
	bl	imp_dispatch_after
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function 31bd4   
sub_31bd4:
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3780608
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3891200  // str "fake"
	add	x9, x8, #96
	ldr	x8, [x19, #32]
	stp	x9, x8, [sp, #8]
	adrp	x8, #4157440
	ldr	x0, [x8, #2584]
	adrp	x8, #4132864
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #16
	add	x3, sp, #8
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4136960
	ldr	x1, [x8, #3760]  // sel askUses:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3780608
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L31c8c
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	add	sp, sp, #64
	ret
L31c8c:
	bl	imp___stack_chk_fail

// @function 31e44   
sub_31e44:
	sub	sp, sp, #208
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x22, x0
	adrp	x8, #3780608
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x8, #4157440
	ldr	x21, [x8, #2728]
	add	x24, x0, #40
	mov	x0, x24
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3891200  // str "\u0421\u043a\u043e\u043b\u044c\u043a\u043e \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0439"
	add	x0, x0, #1824
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3891200  // str "1"
	add	x8, x8, #1856
	adrp	x9, #3891200  // str "5"
	add	x9, x9, #1888
	adrp	x10, #3891200  // str "10"
	add	x10, x10, #1920
	adrp	x11, #3891200  // str "50"
	add	x11, x11, #1952
	stp	x8, x9, [sp, #48]
	stp	x10, x11, [sp, #64]
	adrp	x8, #3891200  // str "100"
	add	x8, x8, #1984
	str	x8, [sp, #80]
	adrp	x0, #3891200  // str "\u0421\u0432\u043e\u0451 \u0447\u0438\u0441\u043b\u043e\u2026"
	add	x0, x0, #2016
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #88]
	adrp	x0, #3891200  // str "\u0431\u0435\u0437 \u043e\u0433\u0440\u0430\u043d\u0438\u0447\u0435\u043d\u0438\u044f"
	add	x0, x0, #2048
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #96]
	adrp	x8, #4157440
	ldr	x0, [x8, #2592]
	adrp	x8, #4132864
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #48
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3780608
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2289664
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #232
	nop
	adrp	x9, #3784704
	add	x9, x9, #336
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x26, x8, #40
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_copyWeak
	ldr	x0, [x22, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x8, #4136960
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	mov	x7, sp
	mov	x0, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x27
	mov	x5, #0
	mov	x6, #0
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_destroyWeak
	ldur	x8, [x29, #-88]
	adrp	x9, #3780608
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L32020
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	add	sp, sp, #208
	ret
L32020:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 3203c   
sub_3203c:
	sub	sp, sp, #208
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x19, x0
	adrp	x8, #3776512
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	cmp	x1, #5
	b.ne	L32100
	mov	x0, #0
	mov	w1, #37760
	movk	w1, #5340, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #3776512
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2285568
	ldr	d0, [x8, #1600]
	adr	x8, #632
	nop
	adrp	x9, #3780608
	add	x9, x9, #1152
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x21, x8, #40
	add	x1, x19, #40
	mov	x0, x21
	bl	imp_objc_copyWeak
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x1, #3776512
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x20
	bl	imp_dispatch_after
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	b	L322dc
L32100:
	mov	x20, x1
	adrp	x28, #4153344
	ldr	x0, [x28, #2576]
	adrp	x8, #4128768
	ldr	x24, [x8, #2736]  // sel numberWithInt:
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #48]
	ldr	x0, [x28, #2576]
	mov	x1, x24
	mov	w2, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #56]
	ldr	x0, [x28, #2576]
	mov	x1, x24
	mov	w2, #10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #64]
	ldr	x0, [x28, #2576]
	mov	x1, x24
	mov	w2, #50
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #72]
	ldr	x0, [x28, #2576]
	mov	x1, x24
	mov	w2, #100
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #80]
	ldr	x0, [x28, #2576]
	mov	x1, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #88]
	ldr	x0, [x28, #2576]
	mov	x1, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #96]
	adrp	x8, #4153344
	ldr	x0, [x8, #2592]
	adrp	x8, #4128768
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #48
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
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
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #4132864
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4128768
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4132864
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #3887104  // str "uses"
	add	x3, x3, #352
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4132864
	ldr	x1, [x8, #3824]  // sel createCode:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L322dc:
	ldur	x8, [x29, #-88]
	adrp	x9, #3776512
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L32314
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	add	sp, sp, #208
	ret
L32314:
	bl	imp___stack_chk_fail

// @function 32318   
sub_32318:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x23, x0
	adrp	x8, #4153344
	ldr	x20, [x8, #2728]
	add	x24, x0, #40
	mov	x0, x24
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3887104  // str "\u0421\u043a\u043e\u043b\u044c\u043a\u043e \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0439"
	add	x0, x0, #1824
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3887104  // str "\u0447\u0438\u0441\u043b\u043e, \u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 250"
	add	x0, x0, #2080
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3776512
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2285568
	ldr	d0, [x8, #1600]
	adr	x8, #180
	nop
	str	d0, [sp, #8]
	adrp	x9, #3780608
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
	adrp	x8, #4128768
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

// @function 32444   
sub_32444:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	mov	x19, x0
	adrp	x8, #4153344
	ldr	x21, [x8, #2736]
	adrp	x8, #4128768
	ldr	x22, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	mov	x0, x1
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4128768
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4128768
	ldr	x1, [x8, #2824]  // sel integerValue
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	sub	x8, x20, #1
	mov	w9, #16959
	movk	w9, #15, lsl #16
	cmp	x8, x9
	b.ls	L32508
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
L32508:
	ldr	x0, [x19, #32]
	adrp	x8, #4132864
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4153344
	ldr	x0, [x8, #2576]
	adrp	x8, #4132864
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4132864
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #3887104  // str "_uses"
	add	x3, x3, #1792
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4132864
	ldr	x1, [x8, #3760]  // sel askUses:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 32754   
sub_32754:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x24, x1
	mov	x21, x0
	adrp	x8, #3776512
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x25, #4153344
	ldr	x0, [x25, #2584]
	adrp	x8, #4128768
	ldr	x27, [x8, #2928]  // sel class
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4128768
	ldr	x28, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L32998
	adrp	x8, #4132864
	ldr	x20, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3887104  // str "code"
	add	x2, x2, #2240
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4153344
	ldr	x0, [x8, #2632]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	tbz	w0, #0, L32990
	adrp	x2, #3887104  // str "code"
	add	x2, x2, #2240
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x24, #200
	b.ne	L3299c
	cbz	x20, L3299c
	adrp	x8, #4153344
	ldr	x0, [x8, #3248]
	adrp	x8, #4132864
	ldr	x1, [x8, #2840]  // sel generalPasteboard
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4132864
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4153344
	ldr	x0, [x8, #3240]
	adrp	x8, #4128768
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #4132864
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4153344
	ldr	x24, [x8, #2728]
	add	x21, x21, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x0, #3887104  // str "\u041a\u043e\u0434 \u0441\u043e\u0437\u0434\u0430\u043d \u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d."
	add	x0, x0, #2272
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3883008  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #48]
	adrp	x28, #4153344
	ldr	x0, [x28, #2592]
	adrp	x8, #4128768
	ldr	x27, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #48
	mov	x1, x27
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3883008  // str "checkmark"
	add	x8, x8, #256
	str	x8, [sp, #40]
	ldr	x0, [x28, #2592]
	add	x2, sp, #40
	mov	x1, x27
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4132864
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3780608
	add	x8, x8, #1280
	str	x8, [sp]
	mov	x0, x24
	mov	x2, x22
	mov	x3, x20
	mov	x4, x23
	mov	x5, x26
	mov	x6, x27
	mov	x7, #-1
	bl	imp_objc_msgSend
	b	L32bb4
L32990:
	mov	x0, x22
	bl	imp_objc_release
L32998:
	mov	x20, #0
L3299c:
	adrp	x8, #4153344
	ldr	x8, [x8, #2728]
	str	x8, [sp, #16]
	add	x21, x21, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x0, #3883008  // str "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c"
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x26, x0
	ldr	x0, [x25, #2584]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L32a24
	adrp	x8, #4132864
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3874816  // str "error"
	add	x2, x2, #1568
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	b	L32a28
L32a24:
	mov	x27, #0
L32a28:
	adrp	x8, #4128768
	ldr	x28, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3887104  // str "owner_only"
	add	x2, x2, #2304
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L32a60
	mov	x24, x20
	adrp	x0, #3887104  // str "\u042d\u0442\u043e\u0442 \u0437\u043d\u0430\u0447\u043e\u043a \u0432\u044b\u0434\u0430\u0451\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u0432\u043b\u0430\u0434\u0435\u043b\u0435\u0446. \u0412\u043e\u0437\u044c\u043c\u0438 \u0442\u043e\u043a\u0435\u043d \u0432 \u0431\u043e\u0442\u0435 (\u00ab\u0442\u043e\u043a\u0435\u043d \u0430\u0434\u043c\u0438\u043d\u043a\u0438\u00bb) \u0438 \u0432\u0441\u0442\u0430\u0432\u044c \u0435\u0433\u043e \u0432 \u00ab\u0422\u043e\u043a\u0435\u043d \u0441\u0435\u0440\u0432\u0435\u0440\u0430\u00bb."
	add	x0, x0, #2336
	bl	sub_38ac0
	mov	x29, x29
	b	L32ae8
L32a60:
	adrp	x2, #3887104  // str "no admin token"
	add	x2, x2, #2368
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L32a90
	mov	x24, x20
	adrp	x0, #3887104  // str "\u041d\u0435\u0442 \u0442\u043e\u043a\u0435\u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0430"
	add	x0, x0, #2400
	bl	sub_38ac0
	mov	x29, x29
	b	L32ae8
L32a90:
	cbz	x24, L32ad4
	mov	x10, x24
	mov	x24, x20
	adrp	x8, #4153344
	ldr	x0, [x8, #2632]
	adrp	x8, #3870720  // str ""
	add	x8, x8, #2368
	cmp	x27, #0
	csel	x8, x8, x27, eq
	adrp	x9, #4132864
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x10, x8, [sp]
	adrp	x2, #3887104  // str "%ld %@"
	add	x2, x2, #2464
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L32ae8
L32ad4:
	mov	x24, x20
	adrp	x0, #3887104  // str "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"
	add	x0, x0, #2432
	bl	sub_38ac0
	mov	x29, x29
L32ae8:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x0, #3883008  // str "\u041e\u043a"
	add	x0, x0, #224
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #32]
	adrp	x20, #4153344
	ldr	x0, [x20, #2592]
	adrp	x8, #4128768
	ldr	x28, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #32
	mov	x1, x28
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3883008  // str "xmark"
	add	x8, x8, #288
	str	x8, [sp, #24]
	ldr	x0, [x20, #2592]
	add	x2, sp, #24
	mov	x1, x28
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4132864
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3780608
	add	x8, x8, #1312
	str	x8, [sp]
	ldr	x0, [sp, #16]
	mov	x2, x22
	mov	x3, x23
	mov	x4, x25
	mov	x5, x27
	mov	x6, x28
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x20, x24
L32bb4:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #4132864
	ldr	x1, [x8, #3720]  // sel load
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #56]
	adrp	x9, #3776512
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L32c44
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret
L32c44:
	bl	imp___stack_chk_fail

// @function 32c48   
sub_32c48:
	ret

// @function 32c4c   
sub_32c4c:
	ret

// @function 32ca4   
sub_32ca4:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4153344
	ldr	x0, [x8, #3328]
	adrp	x8, #4128768
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 32e84   
sub_32e84:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [x21, #32]
	adrp	x8, #4132864
	ldr	x22, [x8, #3840]  // sel indexOfObject:
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x0, [x21, #32]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x23, x8
	ccmp	x0, x8, #0, eq
	b.eq	L32f0c
	cmp	x23, x0
	mov	x8, #-1
	cneg	x8, x8, hs
	csel	x21, xzr, x8, eq
	b	L32fa0
L32f0c:
	adrp	x25, #4153344
	ldr	x23, [x25, #2576]
	ldr	x0, [x21, #40]
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4132864
	ldr	x24, [x8, #3160]  // sel numberWithUnsignedInteger:
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x25, [x25, #2576]
	ldr	x0, [x21, #40]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4132864
	ldr	x1, [x8, #504]  // sel compare:
	mov	x0, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L32fa0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 33b84   
sub_33b84:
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
	sub	sp, sp, #416
	mov	x19, x0
	adrp	x8, #3772416
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	ldr	x0, [x0, #32]
	adrp	x8, #4124672
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L33e6c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #4124672
	ldr	x27, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #272
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L33cb8
	mov	x22, x0
	ldr	x8, [sp, #96]
	ldr	x20, [x8]
	fmov	d8, xzr
	mov	x24, #4638426141214900224
	adrp	x8, #2281472
	ldr	d9, [x8, #2288]
	mov	x25, #4636737291354636288
L33c30:
	mov	x26, #0
	adrp	x8, #4128768
	ldr	x23, [x8, #3928]  // sel sizeOfKey:
L33c3c:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L33c54
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L33c54:
	ldr	x8, [sp, #88]
	ldr	x2, [x8, x26, lsl #3]
	ldr	x0, [x19, #40]
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #2
	fmov	d0, x24
	fcsel	d0, d9, d0, eq
	cmp	x0, #0
	fmov	d1, x25
	fcsel	d0, d1, d0, eq
	fcmp	d8, d0
	fcsel	d8, d0, d8, mi
	add	x26, x26, #1
	cmp	x26, x22
	b.lo	L33c3c
	add	x2, sp, #80
	add	x3, sp, #272
	mov	x0, x21
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L33c30
	b	L33cbc
L33cb8:
	fmov	d8, xzr
L33cbc:
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	add	x2, sp, #16
	add	x3, sp, #144
	str	x0, [sp, #8]
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	fmov	d9, #3.00000000
	cbz	x0, L33e08
	mov	x22, x0
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	fmov	d10, xzr
	fmov	d11, #-3.00000000
	adrp	x21, #4149248
	str	x27, [sp]
L33d14:
	mov	x20, #0
	adrp	x8, #4128768
	ldr	x23, [x8, #3928]  // sel sizeOfKey:
	nop
	ldr	x24, [x8, #3952]
	nop
	ldr	x25, [x8, #656]
L33d30:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L33d48
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L33d48:
	ldr	x8, [sp, #24]
	ldr	x26, [x8, x20, lsl #3]
	ldr	d12, [x19, #72]
	ldr	x0, [x19, #40]
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	cmp	x0, #2
	mov	w8, #3
	mov	w9, #6
	csel	x8, x9, x8, eq
	cmp	x0, #0
	mov	w9, #2
	csel	x8, x9, x8, eq
	scvtf	d0, x8
	fmul	d0, d12, d0
	fadd	d12, d0, d11
	ldr	x0, [x21, #3360]
	frinta	d0, d10
	ldr	x8, [x19, #64]
	ldr	x8, [x8, #8]
	ldr	d1, [x8, #24]
	frinta	d2, d12
	mov	x1, x24
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x19, #48]
	mov	x1, x25
	mov	x2, x27
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	fadd	d0, d12, d9
	fadd	d10, d10, d0
	add	x20, x20, #1
	cmp	x20, x22
	b.lo	L33d30
	add	x2, sp, #16
	add	x3, sp, #144
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L33d14
L33e08:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	fadd	d0, d8, d9
	ldr	x8, [x19, #64]
	ldr	x8, [x8, #8]
	ldr	d1, [x8, #24]
	fadd	d0, d0, d1
	str	d0, [x8, #24]
	ldr	x20, [x19, #56]
	ldr	x0, [x19, #32]
	adrp	x8, #4124672
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4124672
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #4128768
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
L33e6c:
	ldur	x8, [x29, #-144]
	adrp	x9, #3772416
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L33eb0
	add	sp, sp, #416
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
L33eb0:
	bl	imp___stack_chk_fail

// @function 33eb4   
sub_33eb4:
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
	add	x0, x20, #64
	ldr	x1, [x19, #64]
	mov	w2, #8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 33f00   
sub_33f00:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #64]
	mov	w1, #8
	bl	imp__Block_object_dispose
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

// @function 34470   
sub_34470:
	sub	sp, sp, #432
	stp	d15, d14, [sp, #272]
	stp	d13, d12, [sp, #288]
	stp	d11, d10, [sp, #304]
	stp	d9, d8, [sp, #320]
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	mov	x19, x0
	adrp	x8, #3768320
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	ldr	x8, [x0, #32]
	adrp	x9, #4149248
	ldrsw	x9, [x9, #1916]
	ldr	x0, [x8, x9]
	bl	imp_objc_retain
	adrp	x8, #4120576
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #128
	str	x0, [sp, #32]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L346d8
	mov	x22, x0
	ldr	x8, [sp, #80]
	ldr	x9, [x8]
	adrp	x8, #4149248
	ldrsw	x8, [x8, #1944]
	stp	x8, x9, [sp, #48]
	fmov	d14, #-22.00000000
	fmov	d15, #-6.00000000
	fmov	d8, #26.00000000
L3451c:
	mov	x28, #0
	adrp	x8, #4124672
	ldr	x23, [x8, #4000]  // sel tileFor:
	nop
	ldr	x24, [x8, #456]
	nop
	ldr	x25, [x8, #4008]
	adrp	x8, #4120576
	ldr	x26, [x8, #3512]  // sel isEqualToString:
	adrp	x8, #4124672
	ldr	x9, [x8, #160]  // sel frame
	adrp	x8, #4120576
	ldr	x8, [x8, #3120]  // sel setFrame:
	str	x8, [sp, #40]
	adrp	x8, #4124672
	ldr	x8, [x8, #4016]  // sel sizeButtonFor:
	stp	x8, x9, [sp, #16]
L34560:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	ldr	x9, [sp, #56]
	cmp	x8, x9
	b.eq	L3457c
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
L3457c:
	ldr	x8, [sp, #72]
	ldr	x27, [x8, x28, lsl #3]
	ldr	x0, [x19, #32]
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, #40]
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [x19, #32]
	ldr	x9, [sp, #48]
	ldr	x2, [x8, x9]
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L346a4
	mov	x0, x20
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	v4.16b, v9.16b
	mov	v5.16b, v10.16b
	mov	v6.16b, v11.16b
	mov	v7.16b, v12.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L34638
	mov	x0, x20
	ldr	x1, [sp, #40]
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
L34638:
	ldr	x0, [x19, #32]
	ldr	x1, [sp, #16]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMaxX
	fadd	d13, d0, d14
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMinY
	fadd	d1, d0, d15
	mov	x0, x21
	ldr	x1, [sp, #40]
	mov	v0.16b, v13.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L346a4:
	mov	x0, x20
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x28, x22
	b.lo	L34560
	add	x2, sp, #64
	add	x3, sp, #128
	ldr	x0, [sp, #32]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L3451c
L346d8:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3768320
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L34728
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	ldp	d9, d8, [sp, #320]
	ldp	d11, d10, [sp, #304]
	ldp	d13, d12, [sp, #288]
	ldp	d15, d14, [sp, #272]
	add	sp, sp, #432
	ret
L34728:
	bl	imp___stack_chk_fail

// @function 35058   
sub_35058:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	tbnz	x1, #63, L3511c
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x0, #32]
	adrp	x8, #4116480
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, x19
	b.le	L3511c
	ldp	x0, x21, [x20, #32]
	adrp	x8, #4116480
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4120576
	ldr	x1, [x8, #1448]  // sel lastObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4120576
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4120576
	ldr	x1, [x8, #4008]  // sel CGRectValue
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	mov	v8.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	b	L35120
L3511c:
	fmov	d0, #-1.00000000
L35120:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret

// @function 357f8   
sub_357f8:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x0, [x0, #32]
	adrp	x8, #3764224
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #4116480
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 35cc4   
sub_35cc4:
	ldr	x0, [x0, #32]
	adrp	x8, #4120576
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	b	imp_objc_msgSend

// @function 3699c   
sub_3699c:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x8, #2269184
	ldr	d0, [x8, #2376]
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #4112384
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #4116480
	ldr	x1, [x8, #32]  // sel setAlpha:
	adrp	x8, #2269184
	ldr	d0, [x8, #2384]
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 36a10   
sub_36a10:
	sub	sp, sp, #96
	stp	d9, d8, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3760128
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #4112384
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	d0, d1, [x19, #48]
	ldp	d2, d3, [x19, #64]
	ldr	x0, [x19, #32]
	adrp	x8, #4112384
	ldr	x20, [x8, #3120]  // sel setFrame:
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #4116480
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldp	d0, d1, [x19, #48]
	ldp	d2, d3, [x19, #64]
	bl	imp_CGRectGetMaxX
	fmov	d1, #-22.00000000
	fadd	d8, d0, d1
	ldp	d0, d1, [x19, #48]
	ldp	d2, d3, [x19, #64]
	bl	imp_CGRectGetMinY
	fmov	d1, #-6.00000000
	fadd	d1, d0, d1
	ldr	x0, [x19, #40]
	fmov	d2, #26.00000000
	mov	x1, x20
	mov	v0.16b, v8.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #96
	ret

// @function 36ad8   
sub_36ad8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #4112384
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	fmov	s0, wzr
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	adrp	x8, #4116480
	ldr	x1, [x8, #3976]  // sel place:
	mov	w2, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 36c38   
sub_36c38:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, L36c60
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L36c60:
	adrp	x8, #4136960
	ldr	x0, [x8, #2616]
	adrp	x8, #4112384
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3825664
	nop
	ldr	x20, [x8, #160]
	adrp	x8, #4136960
	ldr	x0, [x8, #2984]
	adrp	x8, #4116480
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4112384
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #3764224
	add	x5, x5, #1568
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

// @function 36cf4   
sub_36cf4:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_36d14
	tbz	w0, #0, L36d0c
	ldp	x29, x30, [sp], #16
	ret
L36d0c:
	ldp	x29, x30, [sp], #16
	b	sub_1f34a8

// @function 36d14   
sub_36d14:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4136960
	ldr	x0, [x8, #2568]
	adrp	x8, #4112384
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4112384
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3854336  // str "feature.exactDates"
	add	x2, x2, #2912
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L36d84
	adrp	x8, #4116480
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L36d88
L36d84:
	mov	w20, #1
L36d88:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 36da0   
sub_36da0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x0, #3178496
	add	x0, x0, #3783
	bl	imp_objc_getClass
	adrp	x8, #4120576
	ldr	x19, [x8, #96]  // sel updateWithModel:
	adr	x2, #144
	nop
	adrp	x3, #4173824
	add	x3, x3, #3488
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #3178496
	add	x0, x0, #3820
	bl	imp_objc_getClass
	adr	x2, #208
	nop
	adrp	x3, #4173824
	add	x3, x3, #3496
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #3178496
	add	x0, x0, #3863
	bl	imp_objc_getClass
	adr	x2, #272
	nop
	adrp	x3, #4173824
	add	x3, x3, #3504
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #3178496
	add	x0, x0, #3887
	bl	imp_objc_getClass
	adrp	x8, #4120576
	ldr	x1, [x8, #104]  // sel repostData
	adr	x2, #328
	nop
	adrp	x3, #4173824
	add	x3, x3, #3512
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx

// @function 36e50   
sub_36e50:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #4173824
	ldr	x22, [x8, #3488]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x22
	mov	x0, x20
	mov	x1, x21
	mov	w2, #1
	mov	w3, #0
	bl	sub_370cc
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 36eb4   
sub_36eb4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #4173824
	ldr	x22, [x8, #3496]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x22
	mov	x0, x20
	mov	x1, x21
	mov	w2, #0
	mov	w3, #0
	bl	sub_370cc
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 36f18   
sub_36f18:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #4173824
	ldr	x22, [x8, #3504]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x22
	mov	x0, x20
	mov	x1, x21
	mov	w2, #0
	mov	w3, #1
	bl	sub_370cc
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 36f7c   
sub_36f7c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	adrp	x8, #4173824
	ldr	x8, [x8, #3512]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L36fd0
	adrp	x1, #3870720  // str "aweme"
	add	x1, x1, #2912
	mov	x0, x20
	bl	sub_37988
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L36fd4
L36fd0:
	mov	x20, #0
L36fd4:
	adrp	x1, #3870720  // str "repostTime"
	add	x1, x1, #3488
	mov	x0, x19
	bl	sub_37988
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x20, L37084
	adrp	x8, #4116480
	ldr	x22, [x8, #648]  // sel doubleValue
	adrp	x8, #4112384
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L37084
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2265088
	ldr	d1, [x8, #2424]
	fcmp	d0, d1
	b.le	L37084
	adrp	x8, #4153344
	ldr	x23, [x8, #1200]
	adrp	x8, #4132864
	ldr	x24, [x8, #2576]
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #4108288
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
L37084:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L37094:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue
	b	L370b0
L370b0:
	cmp	w1, #1
	b.ne	L370c4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L37094
L370c4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 370cc   
sub_370cc:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x22, x3
	mov	x21, x2
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_36d14
	cbz	w0, L371a8
	add	x0, sp, #56
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #3756032
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2265088
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #192
	nop
	adrp	x9, #3760128
	add	x9, x9, #1600
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x23, x8, #40
	add	x1, sp, #56
	mov	x0, x23
	bl	imp_objc_copyWeak
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #32]
	strb	w22, [sp, #48]
	strb	w21, [sp, #49]
	ldr	x8, [sp, #16]
	mov	x0, sp
	blr	x8
	adrp	x0, #3756032
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, sp
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
L371a8:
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
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_destroyWeak
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 371f0   
sub_371f0:
	sub	sp, sp, #432
	stp	d9, d8, [sp, #320]
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	mov	x19, x0
	adrp	x8, #3756032
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	cbz	x0, L37904
	str	x19, [sp, #64]
	ldr	x19, [x19, #32]
	str	x0, [sp, #8]
	bl	imp_objc_retain
	str	x0, [sp, #72]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x0, #3174400
	add	x0, x0, #3913
	bl	imp_objc_getClass
	mov	x24, x0
	adrp	x8, #4108288
	cbz	x0, L37298
	mov	x21, x8
	ldr	x19, [x8, #2936]
	mov	x0, x23
	mov	x1, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L372bc
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #24]
	b	L3742c
L37298:
	mov	x21, x8
	adrp	x1, #3866624  // str "model"
	add	x1, x1, #2880
	ldr	x0, [sp, #72]
	bl	sub_37988
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	L372fc
L372bc:
	adrp	x1, #3866624  // str "model"
	add	x1, x1, #2880
	ldr	x0, [sp, #72]
	bl	sub_37988
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L372fc
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #24]
	b	L37424
L372fc:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	adrp	x8, #3866624  // str "aweme"
	add	x8, x8, #2912
	stp	q0, q0, [sp, #80]
	adrp	x9, #3866624  // str "awemeModel"
	add	x9, x9, #2944
	adrp	x10, #3866624  // str "model"
	add	x10, x10, #2880
	stp	x8, x9, [sp, #152]
	str	x10, [sp, #168]
	adrp	x8, #4132864
	ldr	x0, [x8, #2592]
	adrp	x8, #4108288
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #152
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4108288
	ldr	x26, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #176
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L3740c
	ldr	x8, [sp, #96]
	ldr	x28, [x8]
L37378:
	mov	x27, #0
	ldr	x20, [x21, #2936]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L37388:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L373a0
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L373a0:
	ldr	x8, [sp, #88]
	ldr	x1, [x8, x27, lsl #3]
	mov	x0, x23
	bl	sub_37988
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x8, x0
	cbz	x24, L373dc
	str	x8, [sp, #24]
	mov	x0, x8
	mov	x1, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	ldr	x8, [sp, #24]
	tbnz	w0, #0, L3741c
L373dc:
	mov	x0, x8
	bl	imp_objc_release
	add	x27, x27, #1
	cmp	x22, x27
	b.ne	L37388
	add	x2, sp, #80
	add	x3, sp, #176
	mov	x0, x19
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L37378
L3740c:
	mov	x0, x19
	bl	imp_objc_release
	str	xzr, [sp, #24]
	b	L37424
L3741c:
	mov	x0, x19
	bl	imp_objc_release
L37424:
	mov	x0, x25
	bl	imp_objc_release
L3742c:
	ldr	x22, [sp, #72]
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x8, [sp, #64]
	ldrb	w8, [x8, #48]
	adrp	x20, #4108288
	cbz	w8, L37474
	ldr	x0, [sp, #24]
	cbz	x0, L374c4
	adrp	x8, #4153344
	ldr	x1, [x8, #1200]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L374c8
L37474:
	adrp	x1, #3866624  // str "createTime"
	add	x1, x1, #3360
	ldr	x0, [sp, #24]
	bl	sub_37988
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4112384
	ldr	x19, [x8, #648]  // sel doubleValue
	adrp	x8, #4108288
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x19
	bl	imp_objc_msgSend
	fmov	d8, xzr
	cbz	w0, L3759c
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	b	L3759c
L374c4:
	mov	x23, #0
L374c8:
	adrp	x8, #4112384
	ldr	x1, [x8, #648]  // sel doubleValue
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x1, #3866624  // str "timeLabel"
	add	x1, x1, #2848
	mov	x0, x22
	bl	sub_37988
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	v0.16b, v8.16b
	bl	sub_37d70
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4132864
	ldr	x0, [x8, #2656]
	ldr	x1, [x20, #2928]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x1, [x21, #2936]
	mov	x0, x24
	bl	imp_objc_msgSend
	cmp	x19, #0
	cset	w8, eq
	eor	w9, w0, #0x1
	orr	w8, w8, w9
	tbnz	w8, #0, L3758c
	adrp	x8, #4108288
	ldr	x20, [x8, #3600]  // sel text
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_380c8
	mov	x21, x0
	mov	x22, x1
	mov	x0, x25
	bl	imp_objc_release
	mov	x8, #9223372036854775807
	cmp	x21, x8
	b.ne	L37880
	mov	w22, #0
	mov	x21, x19
	b	L378c0
L3758c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L3759c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x1, #3866624  // str "viewIfLoaded"
	add	x1, x1, #3424
	bl	sub_37988
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x25, #4132864
	ldr	x0, [x25, #2744]
	ldr	x20, [x20, #2928]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x23, [x21, #2936]
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L3761c
	adrp	x1, #3866624  // str "view"
	add	x1, x1, #3456
	mov	x0, x19
	bl	sub_37988
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x24
L3761c:
	ldr	x0, [x25, #2744]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x22, xzr, ne
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #64]
	ldrb	w8, [x8, #49]
	str	w8, [sp, #52]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	v0.16b, v8.16b
	bl	sub_37d70
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x20, L3786c
	cbz	x0, L3786c
	str	x0, [sp, #32]
	adrp	x8, #4132864
	ldr	x0, [x8, #2784]
	adrp	x8, #4108288
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	w1, #5
	mov	x2, x19
	bl	sub_38270
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #4108288
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #176
	str	x0, [sp, #72]
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x20, [sp]
	cbz	x0, L37850
	ldr	x8, [sp, #96]
	ldr	x23, [x8]
L37700:
	mov	x26, #0
	adrp	x8, #4116480
	ldr	x9, [x8, #176]  // sel characterSetWithCharactersInString:
	adrp	x8, #4108288
	ldr	x8, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	stp	x8, x9, [sp, #56]
	adrp	x8, #4108288
	ldr	x28, [x8, #2944]  // sel length
	adrp	x8, #4116480
	ldr	x8, [x8, #112]  // sel stringByReplacingCharactersInRange:withString:
	str	x8, [sp, #40]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L37734:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L3774c
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
L3774c:
	ldr	x8, [sp, #88]
	ldr	x24, [x8, x26, lsl #3]
	mov	x0, x24
	bl	sub_1f3768
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_380c8
	mov	x20, x0
	mov	x8, #9223372036854775807
	cmp	x0, x8
	b.eq	L37820
	mov	x22, x1
	adrp	x8, #4132864
	ldr	x0, [x8, #2736]
	ldr	x1, [sp, #64]
	adrp	x2, #3866624  // str " \u00b7\u2022"
	add	x2, x2, #3392
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	ldr	x1, [sp, #56]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	ldr	w8, [sp, #52]
	cbz	w8, L377e4
	cmp	x22, x0
	b.lo	L37818
L377e4:
	mov	x0, x21
	ldp	x4, x1, [sp, #32]
	mov	x2, x20
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	mov	x1, x19
	bl	sub_1f3128
	mov	x0, x19
	bl	imp_objc_release
L37818:
	mov	x0, x25
	bl	imp_objc_release
L37820:
	mov	x0, x21
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x27, x26
	b.ne	L37734
	add	x2, sp, #80
	add	x3, sp, #176
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L37700
L37850:
	ldr	x19, [sp, #72]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x20, [sp]
	ldr	x0, [sp, #32]
L3786c:
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	b	L378f4
L37880:
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #112]  // sel stringByReplacingCharactersInRange:withString:
	mov	x2, x21
	mov	x3, x22
	mov	x4, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w22, #1
L378c0:
	mov	x0, x24
	mov	x1, x21
	bl	sub_1f3128
	cbz	w22, L378e0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L378e0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
L378f4:
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
L37900:
	ldr	x0, [sp, #8]
L37904:
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3756032
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L37944
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	ldp	d9, d8, [sp, #320]
	add	sp, sp, #432
	ret
L37944:
	bl	imp___stack_chk_fail
	b	L3796c
	b	L3796c
	b	L3796c
	b	L3796c
	b	L3796c
	b	L3796c
	b	L3796c
	b	L3796c
	b	L3796c
L3796c:
	cmp	w1, #1
	b.ne	L37980
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L37900
L37980:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 37988   
sub_37988:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x1
	adrp	x8, #3756032
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L37a44
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #4108288
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L37c10
	adrp	x8, #4132864
	ldr	x0, [x8, #2584]
	adrp	x8, #4108288
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4108288
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L37a4c
	adrp	x8, #4108288
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L37cac
L37a44:
	mov	x23, #0
	b	L37cc4
L37a4c:
	mov	x0, x22
	bl	imp_NSSelectorFromString
	mov	x24, x0
	mov	x0, x21
	bl	imp_object_getClass
	mov	x23, x0
	bl	imp_class_isMetaClass
	cbz	w0, L37a7c
	mov	x0, x21
	mov	x1, x24
	bl	imp_class_getClassMethod
	b	L37a88
L37a7c:
	mov	x0, x23
	mov	x1, x24
	bl	imp_class_getInstanceMethod
L37a88:
	mov	x25, x0
	cbz	x0, L37af0
	mov	x0, x25
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L37c10
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	add	x1, sp, #96
	mov	x0, x25
	mov	w2, #32
	bl	imp_method_getReturnType
	add	x8, sp, #96
	mov	w9, #1
	mov	x10, #-4611474908973580288
	movk	x10, #68, lsl #16
	movk	x10, #4, lsl #48
L37acc:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L37c1c
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L37c18
	add	x8, x8, #1
	b	L37acc
L37af0:
	mov	x0, x23
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L37c10
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #4108288
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3854336  // str "_"
	add	x0, x0, #416
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stp	x0, x22, [sp, #80]
	adrp	x8, #4132864
	ldr	x0, [x8, #2592]
	adrp	x8, #4108288
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4108288
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #96
	stp	x1, x24, [sp]
	mov	x0, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L37c08
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, #4112384
L37b90:
	mov	x25, #0
	ldr	x26, [x8, #360]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L37ba0:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L37bb8
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L37bb8:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x25, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x23
	bl	imp_class_getInstanceVariable
	mov	x27, x0
	cbnz	x0, L37c34
	add	x25, x25, #1
	cmp	x24, x25
	b.ne	L37ba0
	add	x2, sp, #16
	add	x3, sp, #96
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #4112384
	cbnz	x0, L37b90
L37c08:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L37c10:
	mov	x23, #0
	b	L37cb4
L37c18:
	cbz	x12, L37c24
L37c1c:
	cmp	w11, #35
	b.ne	L37c68
L37c24:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	b	L37ca8
L37c34:
	mov	x0, x27
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L37d10
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L37d10
	mov	x0, x21
	mov	x1, x27
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L37d14
L37c68:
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
	b.eq	L37c10
	adrp	x8, #4112384
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L37ca8:
	mov	x29, x29
L37cac:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
L37cb4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L37cc4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3756032
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L37d20
	mov	x0, x23
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L37d10:
	mov	x23, #0
L37d14:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	b	L37cb4
L37d20:
	bl	imp___stack_chk_fail
	b	L37d4c
	b	L37d4c
	b	L37d4c
	b	L37d4c
	b	L37d4c
	b	L37d4c
	b	L37d4c
	b	L37d4c
	b	L37d4c
	b	L37d4c
L37d4c:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L37d68
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L37c10
L37d68:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 37d70   
sub_37d70:
	sub	sp, sp, #176
	stp	d9, d8, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	adrp	x8, #3756032
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	adrp	x8, #2265088
	ldr	d1, [x8, #2424]
	fcmp	d0, d1
	b.pl	L37db8
	mov	x21, #0
	b	L38088
L37db8:
	adrp	x8, #2265088
	ldr	d1, [x8, #2344]
	fdiv	d1, d0, d1
	nop
	ldr	d2, [x8, #2432]
	fcmp	d0, d2
	fcsel	d8, d1, d0, gt
	bl	sub_38454
	mov	x20, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x24, #4169728
	ldr	x8, [x24, #3520]
	cbz	x8, L37e10
	adrp	x8, #4169728
	ldr	x0, [x8, #3536]
	adrp	x8, #4108288
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L37f9c
L37e10:
	adrp	x0, #4169728
	add	x0, x0, #3536
	mov	x1, x20
	bl	imp_objc_storeStrong
	adrp	x8, #3866624  // str "ru"
	add	x8, x8, #2976
	adrp	x9, #3866624  // str "ru_RU"
	add	x9, x9, #3008
	adrp	x10, #3866624  // str "uk"
	add	x10, x10, #3040
	stp	x8, x10, [sp, #8]
	adrp	x8, #3866624  // str "uk_UA"
	add	x8, x8, #3072
	stp	x9, x8, [sp, #40]
	adrp	x8, #3866624  // str "be"
	add	x8, x8, #3104
	adrp	x9, #3866624  // str "en"
	add	x9, x9, #3168
	stp	x8, x9, [sp, #24]
	adrp	x8, #3866624  // str "be_BY"
	add	x8, x8, #3136
	adrp	x23, #3866624  // str "en_US"
	add	x23, x23, #3200
	stp	x8, x23, [sp, #56]
	adrp	x8, #4132864
	ldr	x0, [x8, #2584]
	adrp	x8, #4108288
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #40
	add	x3, sp, #8
	mov	w4, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4132864
	ldr	x21, [x8, #3392]
	adrp	x8, #4112384
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, #0
	csel	x2, x23, x0, eq
	adrp	x8, #4116480
	ldr	x1, [x8, #120]  // sel localeWithLocaleIdentifier:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x25, #4132864
	ldr	x0, [x25, #2864]
	adrp	x8, #4108288
	ldr	x22, [x8, #3184]  // sel new
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x8, [x24, #3520]
	str	x0, [x24, #3520]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x24, #3520]
	adrp	x8, #4116480
	ldr	x23, [x8, #128]  // sel setLocale:
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x0, [x24, #3520]
	adrp	x8, #4116480
	ldr	x24, [x8, #136]  // sel setLocalizedDateFormatFromTemplate:
	adrp	x2, #3866624  // str "d MMM jj:mm"
	add	x2, x2, #3232
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2864]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x22, #4169728
	ldr	x8, [x22, #3528]
	str	x0, [x22, #3528]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x22, #3528]
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x0, [x22, #3528]
	adrp	x2, #3866624  // str "d MMM yyyy jj:mm"
	add	x2, x2, #3264
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L37f9c:
	adrp	x24, #4132864
	ldr	x0, [x24, #2872]
	adrp	x8, #4116480
	ldr	x1, [x8, #144]  // sel dateWithTimeIntervalSince1970:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4132864
	ldr	x0, [x8, #3400]
	adrp	x8, #4116480
	ldr	x1, [x8, #152]  // sel currentCalendar
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4116480
	ldr	x21, [x8, #160]  // sel component:fromDate:
	mov	x1, x21
	mov	w2, #4
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x0, [x24, #2872]
	adrp	x8, #4108288
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	mov	x1, x21
	mov	w2, #4
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4165632
	add	x8, x8, #3520
	adrp	x9, #4165632
	add	x9, x9, #3528
	cmp	x23, x21
	csel	x8, x8, x9, eq
	ldr	x0, [x8]
	adrp	x8, #4108288
	ldr	x1, [x8, #344]  // sel stringFromDate:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L38088:
	ldr	x8, [sp, #72]
	adrp	x9, #3751936
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L380c4
	mov	x0, x21
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #176
	b	imp_objc_autoreleaseReturnValue
L380c4:
	bl	imp___stack_chk_fail

// @function 380c8   
sub_380c8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4104192
	ldr	x20, [x8, #2944]  // sel length
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L38108
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #60
	b.ls	L38114
L38108:
	mov	x20, #0
	mov	x21, #9223372036854775807
	b	L381a4
L38114:
	adrp	x8, #4165632
	ldr	x8, [x8, #3552]
	cmn	x8, #1
	b.ne	L381c4
L38124:
	adrp	x8, #4165632
	ldr	x0, [x8, #3544]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x5, x0
	adrp	x8, #4108288
	ldr	x1, [x8, #1680]  // sel firstMatchInString:options:range:
	mov	x0, x21
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L38194
	adrp	x8, #4112384
	ldr	x1, [x8, #168]  // sel range
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x20, x1
	b	L3819c
L38194:
	mov	x20, #0
	mov	x21, #9223372036854775807
L3819c:
	mov	x0, x22
	bl	imp_objc_release
L381a4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L381c4:
	adrp	x0, #4165632
	add	x0, x0, #3552
	adrp	x1, #3756032
	add	x1, x1, #1648
	bl	imp_dispatch_once
	b	L38124

// @function 381dc   
sub_381dc:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4128768
	ldr	x0, [x8, #2632]
	adrp	x8, #4108288
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	adrp	x8, #3862528  // str "(\u0441\u0435\u043a|\u0441|\u043c\u0438\u043d|\u043c|\u0447|\u0447\u0430\u0441(?:\u0430|\u043e\u0432)?|\u0434\u043d(?:\u044f|\u0435\u0439)?|\u0434|\u0434\u0435\u043d\u044c|\u043d\u0435\u0434(?:\u0435\u043b\u0438|\u0435\u043b\u044c|\u0435\u043b\u044f)?|\u043d|\u043c\u0435\u0441(?:\u044f\u0446(?:\u0430|\u0435\u0432)?)?|\u0433|\u0433\u043e\u0434(?:\u0430)?|\u043b\u0435\u0442|\u0445\u0432|\u0433\u043e\u0434|\u0434\u043d|\u0442\u0438\u0436|\u043c\u0456\u0441|\u0440|\u0433\u0430\u0434\u0437|\u0434\u0437|\u0442\u044b\u0434\u0437|s|sec|m|min|mins|h|hr|"
	add	x8, x8, #3296
	str	x8, [sp]
	adrp	x2, #3862528  // str "(\\d+\\s?%@\\.?(\\s?(\u043d\u0430\u0437\u0430\u0434|ago|\u0442\u043e\u043c\u0443|\u0442\u0430\u043c\u0443))?)|(\u0442\u043e\u043b\u044c\u043a\u043e \u0447\u0442\u043e|just now|\u0449\u043e\u0439\u043d\u043e|\u0442\u043e\u043b\u044c\u043a\u0456 \u0448\u0442\u043e|\u0432\u0447\u0435\u0440\u0430|yesterday|\u0443\u0447\u043e\u0440\u0430)"
	add	x2, x2, #3328
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4128768
	ldr	x0, [x8, #3128]
	adrp	x8, #4108288
	ldr	x1, [x8, #1672]  // sel regularExpressionWithPattern:options:error:
	mov	x2, x19
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4165632
	ldr	x8, [x9, #3544]
	str	x0, [x9, #3544]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_objc_release

// @function 38270   
sub_38270:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	str	w1, [sp, #12]
	mov	x21, x0
	adrp	x8, #3751936
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #4108288
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4104192
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L383d0
	mov	x24, x0
	ldr	x8, [sp, #32]
	ldr	w9, [sp, #12]
	sub	w9, w9, #1
	str	w9, [sp, #8]
	ldr	x22, [x8]
	adrp	x23, #4128768
L38318:
	mov	x19, #0
	adrp	x8, #4104192
	ldr	x25, [x8, #2928]  // sel class
	nop
	ldr	x26, [x8, #2936]
	nop
	ldr	x27, [x8, #3936]
L38334:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L3834c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L3834c:
	ldr	x8, [sp, #24]
	ldr	x28, [x8, x19, lsl #3]
	ldr	x0, [x23, #2656]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L38388
	mov	x0, x20
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	b	L383a4
L38388:
	ldr	w8, [sp, #12]
	cmp	w8, #1
	b.lt	L383a4
	mov	x0, x28
	ldr	w1, [sp, #8]
	mov	x2, x20
	bl	sub_38270
L383a4:
	add	x19, x19, #1
	cmp	x19, x24
	b.lo	L38334
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L38318
L383d0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3751936
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L38418
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret
L38418:
	bl	imp___stack_chk_fail

// @function 3841c   
sub_3841c:
	mov	x0, #0
	ret

// @function 38450   
sub_38450:
	b	sub_3df60

// @function 38454   
sub_38454:
	sub	sp, sp, #368
	stp	d9, d8, [sp, #256]
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	adrp	x8, #3751936
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #4128768
	ldr	x0, [x8, #2568]
	adrp	x8, #4104192
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4104192
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3846144  // str "app.language"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x28, #4128768
	ldr	x0, [x28, #2632]
	adrp	x8, #4104192
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4104192
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L3858c
	adrp	x8, #4104192
	ldr	x22, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3862528  // str "ru"
	add	x2, x2, #2976
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L38584
	adrp	x2, #3862528  // str "uk"
	add	x2, x2, #3040
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L38584
	adrp	x2, #3862528  // str "be"
	add	x2, x2, #3104
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L38584
	adrp	x2, #3862528  // str "en"
	add	x2, x2, #3168
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L38584
	adrp	x2, #3862528  // str "kk"
	add	x2, x2, #3552
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L3858c
L38584:
	mov	x0, x19
	b	L385d8
L3858c:
	bl	imp_CFAbsoluteTimeGetCurrent
	mov	v8.16b, v0.16b
	adrp	x27, #4165632
	ldr	x0, [x27, #3576]
	adrp	x8, #4165632
	cbz	x0, L385e4
	ldr	d0, [x8, #3584]
	fsub	d0, d8, d0
	fmov	d1, #20.00000000
	fcmp	d0, d1
	b.mi	L385d8
	adrp	x8, #4128768
	ldr	x0, [x8, #2968]
	adrp	x8, #4108288
	ldr	x22, [x8, #824]  // sel isMainThread
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L385ec
	ldr	x0, [x27, #3576]
L385d8:
	bl	imp_objc_retain
	mov	x20, x0
	b	L38a68
L385e4:
	adrp	x8, #4108288
	ldr	x22, [x8, #824]  // sel isMainThread
L385ec:
	adrp	x8, #4128768
	ldr	x0, [x8, #2968]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x26, #4104192
	cbz	w0, L387c4
	adrp	x24, #4165632
	ldrb	w8, [x24, #3592]
	cbnz	w8, L386ac
	mov	x25, x19
	adrp	x19, #4128768
	ldr	x0, [x19, #2992]
	adrp	x8, #4108288
	ldr	x23, [x8, #944]  // sel sharedApplication
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4108288
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L38654
	strb	wzr, [x24, #3592]
	b	L38698
L38654:
	ldr	x0, [x19, #2992]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4112384
	ldr	x1, [x8, #240]  // sel keyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w8, ne
	strb	w8, [x24, #3592]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L38698:
	mov	x0, x22
	bl	imp_objc_release
	ldrb	w8, [x24, #3592]
	mov	x19, x25
	cbz	w8, L387c4
L386ac:
	adrp	x0, #3862528  // str "AWELanguageManager"
	add	x0, x0, #3584
	bl	imp_NSClassFromString
	mov	x23, x0
	adrp	x0, #3862528  // str "sharedInstance"
	add	x0, x0, #3616
	bl	imp_NSSelectorFromString
	mov	x25, x0
	adrp	x0, #3862528  // str "currentLanguage"
	add	x0, x0, #3648
	bl	imp_NSSelectorFromString
	mov	x22, x0
	adrp	x8, #4104192
	ldr	x24, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x23
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, L38714
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L38718
L38714:
	mov	x23, #0
L38718:
	mov	x0, x23
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L38748
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L3874c
L38748:
	mov	x24, #0
L3874c:
	ldr	x0, [x28, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L3878c
	ldr	x1, [x26, #2944]
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	x0, L3878c
	mov	x0, x24
	bl	imp_objc_retain
	mov	x22, x0
	b	L38790
L3878c:
	mov	x22, #0
L38790:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L387c8
	b	L387b4
	b	L387b4
	b	L387b4
	b	L387b4
L387b4:
	cmp	w1, #1
	b.ne	L38ab8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L387c4:
	mov	x22, #0
L387c8:
	ldr	x1, [x26, #2944]
	mov	x0, x22
	bl	imp_objc_msgSend
	cbnz	x0, L388a8
	adrp	x8, #4128768
	ldr	x0, [x8, #2624]
	adrp	x8, #4104192
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4112384
	ldr	x1, [x8, #248]  // sel preferredLocalizations
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4104192
	ldr	x26, [x8, #3560]  // sel firstObject
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L38844
	mov	x0, x25
	bl	imp_objc_retain
	mov	x27, x22
	mov	x22, x0
	b	L38884
L38844:
	adrp	x8, #4128768
	ldr	x0, [x8, #3392]
	adrp	x8, #4112384
	ldr	x1, [x8, #256]  // sel preferredLanguages
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x26
L38884:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x27, #4165632
L388a8:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x0, [x28, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L388f4
	adrp	x8, #4108288
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L388fc
L388f4:
	adrp	x20, #3846144  // str ""
	add	x20, x20, #2368
L388fc:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #3862528  // str "ru"
	add	x8, x8, #2976
	adrp	x9, #3862528  // str "uk"
	add	x9, x9, #3040
	stp	x8, x9, [sp, #80]
	adrp	x8, #3862528  // str "be"
	add	x8, x8, #3104
	adrp	x9, #3862528  // str "kk"
	add	x9, x9, #3552
	stp	x8, x9, [sp, #96]
	adrp	x8, #4128768
	ldr	x0, [x8, #2592]
	adrp	x8, #4104192
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4104192
	ldr	x24, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #112
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L38a20
	stp	x22, x19, [sp]
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
	adrp	x8, #4108288
	adrp	x23, #3862528  // str "en"
	add	x23, x23, #3168
L38990:
	mov	x28, #0
	mov	x22, x8
	ldr	x25, [x8, #520]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L389a4:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L389bc
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L389bc:
	ldr	x8, [sp, #24]
	ldr	x26, [x8, x28, lsl #3]
	mov	x0, x20
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L38a08
	add	x28, x28, #1
	cmp	x19, x28
	b.ne	L389a4
	add	x2, sp, #16
	add	x3, sp, #112
	mov	x0, x21
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x8, x22
	cbnz	x0, L38990
	b	L38a14
L38a08:
	mov	x0, x26
	bl	imp_objc_retain
	mov	x23, x0
L38a14:
	ldp	x22, x19, [sp]
	adrp	x27, #4165632
	b	L38a28
L38a20:
	adrp	x23, #3862528  // str "en"
	add	x23, x23, #3168
L38a28:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x27, #3576]
	str	x23, [x27, #3576]
	bl	imp_objc_release
	adrp	x8, #4165632
	str	d8, [x8, #3584]
	ldr	x0, [x27, #3576]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
L38a68:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_autorelease
	ldur	x8, [x29, #-112]
	adrp	x9, #3751936
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L38ab4
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	ldp	d9, d8, [sp, #256]
	add	sp, sp, #368
	ret
L38ab4:
	bl	imp___stack_chk_fail
L38ab8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 38ac0   
sub_38ac0:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4128768
	ldr	x0, [x8, #2632]
	adrp	x8, #4104192
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4104192
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L38b58
	adrp	x8, #4104192
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L38b58
	bl	sub_38454
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	sub_3bbc8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L38b68
	mov	x0, x21
	b	L38b8c
L38b58:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	b	L38ba4
L38b68:
	adrp	x8, #4104192
	ldr	x24, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3862528  // str "ru"
	add	x2, x2, #2976
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L38bd0
	mov	x0, x19
L38b8c:
	bl	imp_objc_retain
	mov	x22, x0
L38b94:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L38ba4:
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
L38bd0:
	adrp	x8, #4165632
	ldr	x8, [x8, #3568]
	cmn	x8, #1
	b.ne	L38d20
L38be0:
	adrp	x8, #4165632
	ldr	x0, [x8, #3560]
	adrp	x8, #4108288
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L38c6c
	adrp	x2, #3862528  // str "kk"
	add	x2, x2, #3552
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L38c7c
	adrp	x8, #4104192
	ldr	x25, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x23
	mov	x1, x25
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L38cd4
	mov	x0, x23
	mov	x1, x25
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L38d08
L38c6c:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	b	L38d14
L38c7c:
	adrp	x2, #3862528  // str "uk"
	add	x2, x2, #3040
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L38ca8
	adrp	x8, #4104192
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x23
	mov	w2, #1
	b	L38ce4
L38ca8:
	adrp	x2, #3862528  // str "be"
	add	x2, x2, #3104
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4104192
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	tbz	w0, #0, L38cdc
	mov	x0, x23
	mov	w2, #2
	b	L38ce4
L38cd4:
	mov	x0, x19
	b	L38d04
L38cdc:
	mov	x0, x23
	mov	x2, #0
L38ce4:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, x19, x24, eq
L38d04:
	bl	imp_objc_retain
L38d08:
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
L38d14:
	mov	x0, x23
	bl	imp_objc_release
	b	L38b94
L38d20:
	adrp	x0, #4165632
	add	x0, x0, #3568
	adrp	x1, #3756032
	add	x1, x1, #1688
	bl	imp_dispatch_once
	b	L38be0

// @function 38d38   
sub_38d38:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	adrp	x8, #3751936
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	adrp	x8, #4128768
	ldr	x0, [x8, #2912]
	adrp	x8, #4112384
	ldr	x1, [x8, #232]  // sel dictionaryWithCapacity:
	mov	w19, #1497
	mov	w2, #1497
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4108288
	ldr	x20, [x8, #568]  // sel stringWithUTF8String:
	adrp	x8, #4104192
	ldr	x8, [x8, #2768]  // sel arrayWithObjects:count:
	stp	x8, x0, [sp, #8]
	adrp	x8, #4108288
	ldr	x8, [x8, #656]  // sel setObject:forKeyedSubscript:
	str	x8, [sp]
	adrp	x21, #3756032
	add	x21, x21, #1736
	adrp	x22, #4128768
L38db8:
	ldr	x0, [x22, #2632]
	ldur	x2, [x21, #-8]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #24]
	ldr	x0, [x22, #2632]
	ldr	x2, [x21]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #32]
	ldr	x0, [x22, #2632]
	ldr	x2, [x21, #8]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #40]
	ldr	x0, [x22, #2632]
	ldr	x2, [x21, #16]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #48]
	adrp	x8, #4128768
	ldr	x0, [x8, #2592]
	add	x2, sp, #24
	ldr	x1, [sp, #8]
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x22, #2632]
	ldur	x2, [x21, #-16]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [sp, #16]
	ldr	x1, [sp]
	mov	x2, x27
	mov	x3, x28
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
	add	x21, x21, #40
	subs	x19, x19, #1
	b.ne	L38db8
	adrp	x8, #4165632
	ldr	x0, [x8, #3560]
	ldr	x9, [sp, #16]
	str	x9, [x8, #3560]
	bl	imp_objc_release
	ldr	x8, [sp, #56]
	adrp	x9, #3751936
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L38f14
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret
L38f14:
	bl	imp___stack_chk_fail

// @function 38f58   
sub_38f58:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4128768
	ldr	x0, [x8, #2568]
	adrp	x8, #4104192
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #4165632
	ldr	x8, [x9, #3600]
	str	x0, [x9, #3600]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 392a4   
sub_392a4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x19, #4161536
	add	x19, x19, #3624
	mov	x0, x19
	bl	imp_os_unfair_lock_lock
	adrp	x8, #4161536
	ldr	x0, [x8, #3616]
	adrp	x8, #4104192
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_os_unfair_lock_unlock

// @function 392e4   
sub_392e4:
	ldr	x0, [x0, #32]
	adrp	x8, #4108288
	ldr	x1, [x8, #280]  // sel synchronize
	b	imp_objc_msgSend

// @function 39940   
sub_39940:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_3bad8
	mov	w21, #0
	cbz	x19, L399e4
	cbz	w0, L399e4
	adrp	x8, #4100096
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3858432  // str "off:"
	add	x0, x0, #4032
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_3bae4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4104192
	ldr	x21, [x8, #856]  // sel boolValue
	adrp	x8, #4100096
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L399d8
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	b	L399dc
L399d8:
	mov	w21, #0
L399dc:
	mov	x0, x20
	bl	imp_objc_release
L399e4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 3a290   
sub_3a290:
	sub	sp, sp, #496
	stp	x28, x27, [sp, #400]
	stp	x26, x25, [sp, #416]
	stp	x24, x23, [sp, #432]
	stp	x22, x21, [sp, #448]
	stp	x20, x19, [sp, #464]
	stp	x29, x30, [sp, #480]
	add	x29, sp, #480
	adrp	x8, #3743744
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x8, [x8, #3664]
	cmn	x8, #1
	b.ne	L3a4c4
L3a2d8:
	adrp	x8, #4120576
	ldr	x0, [x8, #2632]
	adrp	x8, #4096000
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4096000
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L3a46c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	adrp	x8, #4157440
	ldr	x0, [x8, #3656]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4096000
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	sub	x3, x29, #216
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L3a3b4
	ldr	x8, [sp, #80]
	ldr	x23, [x8]
	adrp	x24, #4100096
L3a34c:
	mov	x25, #0
	ldr	x22, [x24, #520]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L3a35c:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L3a374
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L3a374:
	ldr	x8, [sp, #72]
	ldr	x2, [x8, x25, lsl #3]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L3a464
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L3a35c
	add	x2, sp, #64
	sub	x3, x29, #216
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L3a34c
L3a3b4:
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #4157440
	ldr	x0, [x8, #3648]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x2, sp
	add	x3, sp, #136
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L3a464
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
	adrp	x24, #4100096
L3a3fc:
	mov	x25, #0
	ldr	x22, [x24, #520]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L3a40c:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L3a424
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L3a424:
	ldr	x8, [sp, #8]
	ldr	x2, [x8, x25, lsl #3]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L3a474
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L3a40c
	mov	x2, sp
	add	x3, sp, #136
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L3a3fc
L3a464:
	mov	w21, #0
	b	L3a478
L3a46c:
	mov	w21, #0
	b	L3a480
L3a474:
	mov	w21, #1
L3a478:
	mov	x0, x20
	bl	imp_objc_release
L3a480:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #3743744
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L3a4dc
	mov	x0, x21
	ldp	x29, x30, [sp, #480]
	ldp	x20, x19, [sp, #464]
	ldp	x22, x21, [sp, #448]
	ldp	x24, x23, [sp, #432]
	ldp	x26, x25, [sp, #416]
	ldp	x28, x27, [sp, #400]
	add	sp, sp, #496
	ret
L3a4c4:
	adrp	x0, #4157440
	add	x0, x0, #3664
	adrp	x1, #3809280
	add	x1, x1, #312
	bl	imp_dispatch_once
	b	L3a2d8
L3a4dc:
	bl	imp___stack_chk_fail

// @function 3a4e0   
sub_3a4e0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #416
	adrp	x8, #3743744
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x27, #4120576
	ldr	x0, [x27, #2632]
	adrp	x8, #4096000
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4096000
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L3a570
	adrp	x8, #4120576
	ldr	x0, [x8, #2576]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L3a578
L3a570:
	mov	w24, #1
	b	L3a78c
L3a578:
	adrp	x8, #4120576
	ldr	x0, [x8, #2592]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L3a640
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4096000
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	sub	x3, x29, #224
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L3a638
	ldr	x8, [sp, #96]
	ldr	x22, [x8]
L3a5dc:
	mov	x23, #0
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L3a5e8:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L3a600
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L3a600:
	ldr	x8, [sp, #88]
	ldr	x0, [x8, x23, lsl #3]
	bl	sub_3a4e0
	cbz	w0, L3a764
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	L3a5e8
	add	x2, sp, #80
	sub	x3, x29, #224
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L3a5dc
L3a638:
	mov	w24, #1
	b	L3a768
L3a640:
	adrp	x8, #4120576
	ldr	x0, [x8, #2584]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L3a770
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #4096000
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #144
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L3a780
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	stp	x23, x8, [sp]
	adrp	x8, #4100096
L3a6ac:
	mov	x23, #0
	ldr	x24, [x8, #456]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L3a6bc:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	ldr	x9, [sp, #8]
	cmp	x8, x9
	b.eq	L3a6d8
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L3a6d8:
	ldr	x8, [sp, #24]
	ldr	x25, [x8, x23, lsl #3]
	ldr	x0, [x27, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L3a778
	mov	x0, x22
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_3a4e0
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	w26, L3a778
	add	x23, x23, #1
	cmp	x28, x23
	b.ne	L3a6bc
	add	x2, sp, #16
	add	x3, sp, #144
	mov	x0, x22
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	w24, #1
	adrp	x8, #4100096
	cbnz	x0, L3a6ac
	b	L3a784
L3a764:
	mov	w24, #0
L3a768:
	mov	x0, x20
	b	L3a788
L3a770:
	mov	w24, #0
	b	L3a78c
L3a778:
	mov	w24, #0
	b	L3a784
L3a780:
	mov	w24, #1
L3a784:
	mov	x0, x22
L3a788:
	bl	imp_objc_release
L3a78c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3743744
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L3a7d0
	mov	x0, x24
	add	sp, sp, #416
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L3a7d0:
	bl	imp___stack_chk_fail

// @function 3a974   
sub_3a974:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4120576
	ldr	x0, [x8, #2568]
	adrp	x8, #4096000
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4100096
	ldr	x1, [x8, #2064]  // sel perfMode
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 3a9c8   
sub_3a9c8:
	sub	sp, sp, #112
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #3743744
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	adrp	x8, #4120576
	ldr	x19, [x8, #3216]
	adrp	x8, #3837952  // str "feature.hideAds"
	add	x8, x8, #480
	adrp	x9, #3854336  // str "feed.noRepeats"
	add	x9, x9, #4064
	stp	x8, x9, [sp, #8]
	adrp	x8, #3837952  // str "comments.copyNoAt"
	add	x8, x8, #2848
	adrp	x9, #3837952  // str "comments.repost"
	add	x9, x9, #2432
	stp	x8, x9, [sp, #24]
	adrp	x8, #3837952  // str "feature.readAll"
	add	x8, x8, #1792
	adrp	x9, #3858432  // str "story.likeCount"
	add	x9, x9, #0
	stp	x8, x9, [sp, #40]
	adrp	x8, #3837952  // str "nick.shimmer"
	add	x8, x8, #832
	adrp	x9, #3837952  // str "nick.particles"
	add	x9, x9, #864
	stp	x8, x9, [sp, #56]
	adrp	x8, #4120576
	ldr	x0, [x8, #2592]
	adrp	x8, #4096000
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4100096
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4157440
	ldr	x8, [x9, #3632]
	str	x0, [x9, #3632]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-24]
	adrp	x9, #3743744
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L3aac8
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	add	sp, sp, #112
	ret
L3aac8:
	bl	imp___stack_chk_fail

// @function 3aacc   
sub_3aacc:
	sub	sp, sp, #432
	stp	x28, x27, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	adrp	x8, #3743744
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	adrp	x8, #3858432  // str "cld."
	add	x8, x8, #32
	adrp	x9, #3858432  // str "app."
	add	x9, x9, #64
	stp	x8, x9, [sp, #88]
	adrp	x8, #3858432  // str "pip."
	add	x8, x8, #96
	adrp	x9, #3858432  // str "offline."
	add	x9, x9, #128
	stp	x8, x9, [sp, #104]
	adrp	x8, #3858432  // str "emoji."
	add	x8, x8, #160
	adrp	x9, #3858432  // str "links."
	add	x9, x9, #192
	stp	x8, x9, [sp, #120]
	adrp	x8, #3854336  // str "feature."
	add	x8, x8, #3968
	adrp	x9, #3858432  // str "feed."
	add	x9, x9, #224
	stp	x8, x9, [sp, #136]
	adrp	x8, #3858432  // str "inbox."
	add	x8, x8, #256
	adrp	x9, #3858432  // str "stickers."
	add	x9, x9, #288
	stp	x8, x9, [sp, #152]
	adrp	x8, #3858432  // str "avatar."
	add	x8, x8, #320
	adrp	x9, #3858432  // str "font."
	add	x9, x9, #352
	stp	x8, x9, [sp, #168]
	adrp	x8, #3858432  // str "accent."
	add	x8, x8, #384
	adrp	x9, #3858432  // str "comments."
	add	x9, x9, #416
	stp	x8, x9, [sp, #184]
	adrp	x8, #3858432  // str "typing."
	add	x8, x8, #448
	adrp	x9, #3858432  // str "region."
	add	x9, x9, #480
	stp	x8, x9, [sp, #200]
	adrp	x8, #3858432  // str "videoMeta."
	add	x8, x8, #512
	adrp	x9, #3858432  // str "notices."
	add	x9, x9, #544
	stp	x8, x9, [sp, #216]
	adrp	x8, #3858432  // str "privacy."
	add	x8, x8, #576
	adrp	x9, #3858432  // str "flags."
	add	x9, x9, #608
	stp	x8, x9, [sp, #232]
	adrp	x8, #3858432  // str "sponsor."
	add	x8, x8, #640
	adrp	x9, #3858432  // str "chat."
	add	x9, x9, #672
	stp	x8, x9, [sp, #248]
	adrp	x8, #3858432  // str "video."
	add	x8, x8, #704
	adrp	x9, #3858432  // str "speed."
	add	x9, x9, #736
	stp	x8, x9, [sp, #264]
	adrp	x8, #3858432  // str "story."
	add	x8, x8, #768
	adrp	x9, #3858432  // str "vibe."
	add	x9, x9, #800
	stp	x8, x9, [sp, #280]
	adrp	x8, #3858432  // str "oled."
	add	x8, x8, #832
	adrp	x9, #3858432  // str "motionBlur."
	add	x9, x9, #864
	stp	x8, x9, [sp, #296]
	adrp	x8, #3858432  // str "streak."
	add	x8, x8, #896
	adrp	x9, #3854336  // str "fun."
	add	x9, x9, #4000
	stp	x8, x9, [sp, #312]
	adrp	x8, #3858432  // str "appIcon."
	add	x8, x8, #928
	adrp	x9, #3858432  // str "covers."
	add	x9, x9, #960
	stp	x8, x9, [sp, #328]
	adrp	x8, #3858432  // str "konata."
	add	x8, x8, #992
	adrp	x9, #3858432  // str "theme."
	add	x9, x9, #1024
	stp	x8, x9, [sp, #344]
	adrp	x8, #3858432  // str "tabbar."
	add	x8, x8, #1056
	adrp	x9, #3858432  // str "menu."
	add	x9, x9, #1088
	stp	x8, x9, [sp, #360]
	adrp	x20, #4120576
	ldr	x0, [x20, #2592]
	adrp	x8, #4096000
	ldr	x19, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #88
	mov	x1, x19
	mov	w3, #36
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4157440
	ldr	x8, [x9, #3648]
	str	x0, [x9, #3648]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3858432  // str "streak.journal"
	add	x8, x8, #1120
	adrp	x9, #3858432  // str "streak.lastCheck"
	add	x9, x9, #1152
	stp	x8, x9, [sp]
	adrp	x8, #3858432  // str "streak.state"
	add	x8, x8, #1184
	adrp	x9, #3858432  // str "streak.sent"
	add	x9, x9, #1216
	stp	x8, x9, [sp, #16]
	adrp	x8, #3858432  // str "streak.consent"
	add	x8, x8, #1248
	adrp	x9, #3858432  // str "streak.known"
	add	x9, x9, #1280
	stp	x8, x9, [sp, #32]
	adrp	x8, #3858432  // str "streak.contacts"
	add	x8, x8, #1312
	adrp	x9, #3858432  // str "streak.convSent"
	add	x9, x9, #1344
	stp	x8, x9, [sp, #48]
	adrp	x8, #3858432  // str "streak.lastSent"
	add	x8, x8, #1376
	adrp	x9, #3837952  // str "konata.sound"
	add	x9, x9, #2784
	stp	x8, x9, [sp, #64]
	adrp	x8, #3837952  // str "konata.image"
	add	x8, x8, #2816
	str	x8, [sp, #80]
	ldr	x0, [x20, #2592]
	mov	x2, sp
	mov	x1, x19
	mov	w3, #11
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4157440
	ldr	x8, [x9, #3656]
	str	x0, [x9, #3656]
	mov	x0, x8
	bl	imp_objc_release
	ldur	x8, [x29, #-40]
	adrp	x9, #3743744
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L3ad60
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x28, x27, [sp, #384]
	add	sp, sp, #432
	ret
L3ad60:
	bl	imp___stack_chk_fail

// @function 3ad64   
sub_3ad64:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x25, #4120576
	ldr	x0, [x25, #2568]
	adrp	x8, #4096000
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4096000
	ldr	x24, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3858432  // str "update.latest"
	add	x2, x2, #1440
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x26, #4120576
	ldr	x0, [x26, #2632]
	adrp	x8, #4096000
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4096000
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L3aea0
	adrp	x8, #4096000
	ldr	x21, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L3aea0
	ldr	x0, [x25, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x2, #3858432  // str "update.latestBuild"
	add	x2, x2, #1504
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4096000
	ldr	x24, [x8, #2824]  // sel integerValue
	nop
	ldr	x1, [x8, #2832]
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L3aea8
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	L3aea8
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #176
	cset	w8, gt
	b	L3af88
L3aea0:
	mov	x21, #0
	b	L3afa0
L3aea8:
	adrp	x8, #4120576
	ldr	x0, [x8, #2624]
	adrp	x8, #4096000
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4096000
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adrp	x2, #3837952  // str "SkyTokDisplayVersion"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x26, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L3af40
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x22, #3837952  // str "2.1.67"
	add	x22, x22, #4064
	cbz	x0, L3af48
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #24
	csel	x22, x24, x22, lo
	b	L3af48
L3af40:
	adrp	x22, #3837952  // str "2.1.67"
	add	x22, x22, #4064
L3af48:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4100096
	ldr	x1, [x8, #552]  // sel compare:options:
	mov	x0, x19
	mov	x2, x21
	mov	w3, #64
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x22, #1
	cset	w8, eq
L3af88:
	cmp	w8, #0
	csel	x0, x19, xzr, ne
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
L3afa0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 3afc4   
sub_3afc4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x20, #4157440
	ldr	x8, [x20, #3672]
	cbz	x8, L3afe8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L3afe8:
	adrp	x0, #3743744
	ldr	x0, [x0, #816]
	adrp	x3, #3743744
	ldr	x3, [x3, #808]
	mov	x1, #0
	mov	x2, #0
	bl	imp_dispatch_source_create
	ldr	x8, [x20, #3672]
	str	x0, [x20, #3672]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x19, [x20, #3672]
	mov	x0, #0
	mov	x1, #48128
	movk	x1, #26016, lsl #16
	movk	x1, #1, lsl #32
	bl	imp_dispatch_time
	mov	x1, x0
	mov	x0, x19
	mov	x2, #49152
	movk	x2, #9299, lsl #16
	movk	x2, #5029, lsl #32
	mov	x3, #22528
	movk	x3, #63559, lsl #16
	movk	x3, #13, lsl #32
	bl	imp_dispatch_source_set_timer
	ldr	x0, [x20, #3672]
	adrp	x1, #3805184
	add	x1, x1, #344
	bl	imp_dispatch_source_set_event_handler
	ldr	x0, [x20, #3672]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_dispatch_resume

// @function 3b070   
sub_3b070:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4116480
	ldr	x19, [x8, #3408]
	nop
	ldr	x0, [x8, #2792]
	adrp	x8, #4091904
	ldr	x1, [x8, #3944]  // sel URLWithString:
	adrp	x2, #3854336  // str "https://skytok.site/releases.json"
	add	x2, x2, #1408
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4100096
	ldr	x1, [x8, #336]  // sel requestWithURL:cachePolicy:timeoutInterval:
	fmov	d0, #15.00000000
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4116480
	ldr	x0, [x8, #2800]
	adrp	x8, #4091904
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4096000
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	adrp	x3, #3805184
	add	x3, x3, #376
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4091904
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 3b154   
sub_3b154:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x3
	mov	x20, x2
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x19, L3b1d4
	adrp	x8, #4116480
	ldr	x0, [x8, #2960]
	adrp	x8, #4100096
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L3b1d8
L3b1d4:
	mov	x22, #0
L3b1d8:
	adrp	x8, #4116480
	ldr	x0, [x8, #2592]
	adrp	x8, #4091904
	ldr	x24, [x8, #2928]  // sel class
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4091904
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L3b22c
	adrp	x8, #4091904
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L3b230
L3b22c:
	mov	x23, #0
L3b230:
	adrp	x8, #4116480
	ldr	x0, [x8, #2584]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x28, #4096000
	cbz	w0, L3b330
	ldr	x1, [x28, #456]
	adrp	x2, #3854336  // str "tag_name"
	add	x2, x2, #1536
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #4116480
	ldr	x0, [x8, #2632]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L3b338
	adrp	x8, #4096000
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3854336  // str "v"
	add	x2, x2, #1696
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x26, x25
	cbz	w0, L3b2e8
	adrp	x8, #4096000
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
L3b2e8:
	adrp	x8, #4091904
	ldr	x1, [x8, #3552]  // sel componentsSeparatedByString:
	adrp	x2, #3833856  // str "-"
	add	x2, x2, #4000
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4091904
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_release
	b	L3b340
L3b330:
	mov	x24, #0
	b	L3b350
L3b338:
	mov	x24, #0
	mov	x26, x25
L3b340:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L3b350:
	adrp	x8, #4091904
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	x0, L3b468
	ldr	x1, [x28, #456]
	adrp	x2, #3854336  // str "mod_build"
	add	x2, x2, #1600
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4091904
	ldr	x26, [x8, #2824]  // sel integerValue
	nop
	ldr	x1, [x8, #2832]
	mov	x2, x26
	bl	imp_objc_msgSend
	cbz	w0, L3b3e8
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	L3b3e8
	adrp	x8, #4116480
	ldr	x27, [x8, #2576]
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4096000
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L3b3ec
L3b3e8:
	mov	x0, #0
L3b3ec:
	adrp	x8, #3739648
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	adrp	x8, #2248704
	ldr	d0, [x8, #1600]
	str	d0, [sp, #24]
	adr	x8, #212
	nop
	adrp	x9, #3739648
	add	x9, x9, #2944
	stp	x8, x9, [sp, #32]
	stp	x24, x0, [sp, #48]
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x0, #3739648
	ldr	x0, [x0, #808]
	add	x1, sp, #16
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	b	L3b48c
L3b468:
	adrp	x8, #4116480
	ldr	x0, [x8, #2560]
	adrp	x8, #4091904
	ldr	x1, [x8, #2712]  // sel log:
	str	x21, [sp]
	adrp	x2, #3854336  // str "update: feed not read (%@)"
	add	x2, x2, #1568
	bl	imp_objc_msgSend
	mov	x0, x24
L3b48c:
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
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

// @function 3b4d8   
sub_3b4d8:
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x21, x0
	adrp	x8, #3739648
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #88]
	adrp	x24, #4116480
	ldr	x0, [x24, #2568]
	adrp	x8, #4091904
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4091904
	ldr	x25, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3854336  // str "update.latest"
	add	x2, x2, #1440
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x21, #32]
	adrp	x8, #4096000
	ldr	x27, [x8, #904]  // sel isEqual:
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	w23, L3b58c
	adrp	x8, #4091904
	ldr	x26, [x8, #2848]  // sel setObject:forKey:
	b	L3b5c8
L3b58c:
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x2, [x21, #32]
	adrp	x8, #4091904
	ldr	x26, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3854336  // str "update.latest"
	add	x3, x3, #1440
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L3b5c8:
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x2, [x21, #40]
	adrp	x3, #3854336  // str "update.latestBuild"
	add	x3, x3, #1504
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4116480
	ldr	x19, [x8, #2560]
	ldr	x23, [x21, #32]
	nop
	ldr	x0, [x8, #2624]
	adrp	x8, #4091904
	ldr	x1, [x8, #2912]  // sel mainBundle
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4091904
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adrp	x2, #3833856  // str "SkyTokDisplayVersion"
	add	x2, x2, #4032
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4116480
	ldr	x0, [x8, #2632]
	adrp	x8, #4091904
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4091904
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L3b6c4
	adrp	x8, #4091904
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x21, #3833856  // str "2.1.67"
	add	x21, x21, #4064
	cbz	x0, L3b6cc
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #24
	csel	x21, x28, x21, lo
	b	L3b6cc
L3b6c4:
	adrp	x21, #3833856  // str "2.1.67"
	add	x21, x21, #4064
L3b6cc:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x28
	bl	imp_objc_release
	bl	sub_3ad64
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3854336  // str " \u2192 update available"
	add	x8, x8, #1664
	adrp	x9, #3833856  // str ""
	add	x9, x9, #2368
	cmp	x0, #0
	csel	x8, x9, x8, eq
	adrp	x9, #4091904
	ldr	x1, [x9, #2712]  // sel log:
	stp	x21, x8, [sp, #8]
	str	x23, [sp]
	adrp	x2, #3854336  // str "update: feed %@, this build %@%@"
	add	x2, x2, #1632
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	bl	sub_3ad64
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x23, #4116480
	cbz	x0, L3ba90
	ldr	x0, [x23, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #3854336  // str "update.notified"
	add	x2, x2, #1472
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w27, #0, L3ba90
	ldr	x0, [x23, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #3833856  // str "update.notify"
	add	x2, x2, #448
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x25, L3b7fc
	adrp	x8, #4096000
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x25
	bl	imp_objc_msgSend
	cbz	w0, L3ba88
L3b7fc:
	adrp	x8, #4116480
	ldr	x0, [x8, #3416]
	adrp	x8, #4096000
	ldr	x1, [x8, #984]  // sel topViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L3ba80
	ldr	x0, [x23, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x3, #3854336  // str "update.notified"
	add	x3, x3, #1472
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4116480
	ldr	x8, [x8, #2728]
	str	x8, [sp, #32]
	adrp	x23, #4116480
	ldr	x21, [x23, #2632]
	adrp	x0, #3854336  // str "\u0412\u044b\u0448\u043b\u0430 skytok %@"
	add	x0, x0, #1728
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #4096000
	ldr	x20, [x8, #352]  // sel stringWithFormat:
	str	x19, [sp]
	mov	x0, x21
	mov	x1, x20
	str	x2, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	ldr	x28, [x23, #2632]
	adrp	x0, #3854336  // str "\u0423 \u0442\u0435\u0431\u044f %@. \u041e\u0431\u043d\u043e\u0432\u0438 \u0447\u0435\u0440\u0435\u0437 SkyStore."
	add	x0, x0, #1760
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4116480
	ldr	x0, [x8, #2624]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #3833856  // str "SkyTokDisplayVersion"
	add	x2, x2, #4032
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x23, #2632]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L3b95c
	adrp	x8, #4091904
	ldr	x23, [x8, #2944]  // sel length
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x22, #3833856  // str "2.1.67"
	add	x22, x22, #4064
	cbz	x0, L3b964
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #24
	csel	x22, x21, x22, lo
	b	L3b964
L3b95c:
	adrp	x22, #3833856  // str "2.1.67"
	add	x22, x22, #4064
L3b964:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	str	x22, [sp]
	mov	x0, x28
	mov	x1, x20
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #3846144  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #80]
	adrp	x24, #4116480
	ldr	x0, [x24, #2592]
	adrp	x8, #4091904
	ldr	x22, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	x1, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3854336  // str "arrow.down.circle"
	add	x8, x8, #1792
	str	x8, [sp, #72]
	ldr	x0, [x24, #2592]
	add	x2, sp, #72
	mov	x1, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4096000
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3805184
	add	x8, x8, #408
	str	x8, [sp]
	ldp	x24, x0, [sp, #24]
	mov	x2, x27
	mov	x3, x24
	mov	x4, x20
	mov	x5, x23
	mov	x6, x22
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L3ba80:
	mov	x0, x27
	bl	imp_objc_release
L3ba88:
	mov	x0, x25
	bl	imp_objc_release
L3ba90:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #88]
	adrp	x9, #3739648
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L3bad0
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	add	sp, sp, #192
	ret
L3bad0:
	bl	imp___stack_chk_fail

// @function 3bad4   
sub_3bad4:
	ret

// @function 3bad8   
sub_3bad8:
	adrp	x8, #4153344
	ldrb	w0, [x8, #3680]
	ret

// @function 3bae4   
sub_3bae4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x20, #4153344
	add	x20, x20, #3704
	mov	x0, x20
	bl	imp_os_unfair_lock_lock
	adrp	x8, #4153344
	ldr	x0, [x8, #3696]
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	imp_os_unfair_lock_unlock
	adrp	x8, #4096000
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3854336  // str "flags"
	add	x2, x2, #1824
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4116480
	ldr	x0, [x8, #2584]
	adrp	x8, #4091904
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4091904
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, #0
	cbz	x19, L3bba4
	cbz	w0, L3bba4
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
L3bba4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 3bbc8   
sub_3bbc8:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x21, #4153344
	add	x21, x21, #3704
	mov	x0, x21
	bl	imp_os_unfair_lock_lock
	adrp	x8, #4153344
	ldr	x0, [x8, #3696]
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_os_unfair_lock_unlock
	adrp	x8, #4096000
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3854336  // str "strings"
	add	x2, x2, #1856
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x27, #4116480
	ldr	x0, [x27, #2584]
	adrp	x8, #4091904
	ldr	x24, [x8, #2928]  // sel class
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4091904
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L3bd10
	adrp	x8, #4091904
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x26, #0
	cbz	x19, L3bdb4
	cbz	x0, L3bdb4
	mov	x0, x21
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x26, #4116480
	ldr	x0, [x26, #2632]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L3bd18
	adrp	x8, #4091904
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3850240  // str "ru"
	add	x2, x2, #2976
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x22, xzr, ne
	bl	imp_objc_retain
	mov	x26, x0
	b	L3bdac
L3bd10:
	mov	x26, #0
	b	L3bdb4
L3bd18:
	ldr	x0, [x27, #2584]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L3bd90
	mov	x0, x22
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x26, #2632]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L3bd98
	adrp	x8, #4091904
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x23
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x23, eq
	b	L3bd9c
L3bd90:
	mov	x26, #0
	b	L3bdac
L3bd98:
	mov	x0, #0
L3bd9c:
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
L3bdac:
	mov	x0, x22
	bl	imp_objc_release
L3bdb4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue

// @function 3bdec   
sub_3bdec:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbz	w0, #0, L3be0c
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L3be0c:
	adrp	x8, #4116480
	ldr	x19, [x8, #2888]
	bl	sub_3c1fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4100096
	ldr	x1, [x8, #352]  // sel dataWithContentsOfURL:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w1, #0
	bl	sub_3be8c
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, #0
	mov	x1, #48128
	movk	x1, #26016, lsl #16
	movk	x1, #1, lsl #32
	bl	imp_dispatch_time
	adrp	x1, #3739648
	ldr	x1, [x1, #808]
	adrp	x2, #3805184
	add	x2, x2, #440
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_dispatch_after

// @function 3be8c   
sub_3be8c:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L3beec
	adrp	x8, #4116480
	ldr	x0, [x8, #2960]
	adrp	x8, #4100096
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L3bef0
L3beec:
	mov	x20, #0
L3bef0:
	adrp	x22, #4116480
	ldr	x0, [x22, #2584]
	adrp	x8, #4091904
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4091904
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L3c1d0
	str	w21, [sp, #44]
	adrp	x8, #4096000
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3854336  // str "v"
	add	x2, x2, #1696
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x23, #4116480
	ldr	x0, [x23, #2576]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L3bf8c
	adrp	x2, #3854336  // str "v"
	add	x2, x2, #1696
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	b	L3bfa0
L3bf8c:
	ldr	x0, [x23, #2576]
	adrp	x8, #4091904
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
L3bfa0:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	mov	x0, x24
	bl	imp_objc_release
	adrp	x28, #4153344
	add	x28, x28, #3704
	mov	x0, x28
	bl	imp_os_unfair_lock_lock
	adrp	x24, #4153344
	ldr	x0, [x24, #3696]
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x28
	bl	imp_os_unfair_lock_unlock
	adrp	x2, #3854336  // str "v"
	add	x2, x2, #1696
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x28
	bl	imp_os_unfair_lock_lock
	ldr	x0, [x24, #3696]
	str	x27, [x24, #3696]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_os_unfair_lock_unlock
	adrp	x2, #3850240  // str "flags"
	add	x2, x2, #1824
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [x22, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x26, #4087808
	tbz	w0, #0, L3c0b4
	adrp	x2, #3850240  // str "flags"
	add	x2, x2, #1824
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [x26, #3520]
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w8, ne
	adrp	x9, #4149248
	strb	w8, [x9, #3680]
	mov	x0, x25
	bl	imp_objc_release
	b	L3c0bc
L3c0b4:
	adrp	x8, #4149248
	strb	wzr, [x8, #3680]
L3c0bc:
	mov	x0, x28
	bl	imp_objc_release
	ldr	w8, [sp, #44]
	mov	x24, x23
	cbz	w8, L3c100
	bl	sub_3c1fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4091904
	ldr	x1, [x8, #1992]  // sel writeToURL:atomically:
	mov	x0, x19
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L3c100:
	adrp	x8, #4091904
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x0, x24
	ldr	x23, [sp, #32]
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L3c1c0
	adrp	x8, #4112384
	ldr	x22, [x8, #2560]
	adrp	x2, #3850240  // str "flags"
	add	x2, x2, #1824
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x26, [x26, #3520]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x28, x0
	adrp	x2, #3850240  // str "strings"
	add	x2, x2, #1856
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #4087808
	ldr	x1, [x8, #2712]  // sel log:
	stp	x28, x0, [sp, #8]
	str	x23, [sp]
	adrp	x2, #3850240  // str "config: v%@ (%lu flags, %lu strings)"
	add	x2, x2, #1888
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x0, #3735552
	ldr	x0, [x0, #808]
	adrp	x1, #3801088
	add	x1, x1, #536
	bl	imp_dispatch_async
L3c1c0:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L3c1d0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	b	imp_objc_release

// @function 3c1fc   
sub_3c1fc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4112384
	ldr	x0, [x8, #2776]
	adrp	x8, #4087808
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4091904
	ldr	x1, [x8, #2368]  // sel URLsForDirectory:inDomains:
	mov	w2, #13
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4087808
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4091904
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	adrp	x2, #3850240  // str "skytok-config.json"
	add	x2, x2, #1920
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 3c2b4   
sub_3c2b4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3c3ac
	adrp	x8, #4112384
	ldr	x0, [x8, #2976]
	adrp	x8, #4091904
	ldr	x1, [x8, #832]  // sel scheduledTimerWithTimeInterval:repeats:block:
	adrp	x3, #3801088
	add	x3, x3, #472
	adrp	x8, #2244608
	ldr	d0, [x8, #2448]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4091904
	ldr	x1, [x8, #840]  // sel setTolerance:
	mov	x8, #4638144666238189568
	fmov	d0, x8
	bl	imp_objc_msgSend
	adrp	x8, #4112384
	ldr	x0, [x8, #2616]
	adrp	x8, #4087808
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3735552
	ldr	x8, [x8, #408]
	ldr	x21, [x8]
	adrp	x8, #4112384
	ldr	x0, [x8, #2984]
	adrp	x8, #4091904
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4087808
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #3801088
	add	x5, x5, #504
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
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 3c3ac   
sub_3c3ac:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_2184dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L3c4e4
	adrp	x8, #4112384
	ldr	x20, [x8, #2952]
	nop
	ldr	x21, [x8, #2792]
	adrp	x8, #4087808
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x2, #3850240  // str "/config.json"
	add	x2, x2, #1952
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4087808
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4091904
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4091904
	ldr	x1, [x8, #776]  // sel setTimeoutInterval:
	fmov	d0, #15.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4096000
	ldr	x1, [x8, #360]  // sel setCachePolicy:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4112384
	ldr	x0, [x8, #2800]
	adrp	x8, #4087808
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4091904
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	adrp	x3, #3801088
	add	x3, x3, #568
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4087808
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L3c4e4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 3c4f8   
sub_3c4f8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4112384
	ldr	x0, [x8, #2992]
	adrp	x8, #4091904
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4091904
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x20, L3c54c
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L3c54c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_3c3ac

// @function 3c558   
sub_3c558:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_CACurrentMediaTime
	adrp	x19, #4149248
	ldr	d1, [x19, #3688]
	fsub	d0, d0, d1
	adrp	x8, #2244608
	ldr	d1, [x8, #1800]
	fcmp	d0, d1
	b.pl	L3c590
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L3c590:
	bl	imp_CACurrentMediaTime
	str	d0, [x19, #3688]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_3c3ac

// @function 3c5a4   
sub_3c5a4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4112384
	ldr	x0, [x8, #2568]
	adrp	x8, #4087808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4096000
	ldr	x1, [x8, #288]  // sel notifyChanged
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 3c5ec   
sub_3c5ec:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x2
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4112384
	ldr	x0, [x8, #2808]
	adrp	x8, #4087808
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4087808
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L3c664
	adrp	x8, #4087808
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #200
	b.ne	L3c664
	mov	x0, x19
	mov	w1, #1
	bl	sub_3be8c
L3c664:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 3c67c   
sub_3c67c:
	sub	sp, sp, #224
	stp	x28, x27, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x19, x3
	mov	x20, x2
	mov	x23, x1
	mov	x25, x0
	bl	imp__dyld_image_count
	cbz	w0, L3ca54
	mov	x22, x0
	mov	w21, #0
	mov	w24, #0
	add	x8, x25, #8
	str	x8, [sp, #96]
	mov	w26, #-2147483648
	mov	w27, #-1073741824
	stp	x20, x19, [sp, #16]
	str	w0, [sp, #12]
L3c6d8:
	mov	x0, x24
	bl	imp__dyld_get_image_name
	mov	x25, x0
	mov	x0, x24
	bl	imp__dyld_get_image_header
	cbz	x25, L3ca44
	cbz	x0, L3ca44
	str	x0, [sp, #48]
	ldr	w8, [x0]
	mov	w9, #64207
	movk	w9, #65261, lsl #16
	cmp	w8, w9
	b.ne	L3ca44
	cbz	x20, L3c720
	mov	x0, x25
	mov	x1, x20
	bl	imp_strstr
	cbz	x0, L3ca44
L3c720:
	cbz	x19, L3c734
	mov	x0, x25
	mov	x1, x19
	bl	imp_strstr
	cbnz	x0, L3ca44
L3c734:
	stp	w24, w21, [sp, #36]
	mov	x0, x24
	bl	imp__dyld_get_image_vmaddr_slide
	str	x0, [sp, #72]
	ldr	x8, [sp, #48]
	ldr	w24, [x8, #16]
	cbz	w24, L3ca30
	mov	x21, #0
	mov	x20, #0
	mov	x19, #0
	add	x25, x8, #32
	mov	x22, x24
	mov	x28, x25
L3c768:
	ldr	w8, [x25]
	cmp	w8, #2
	b.eq	L3c7a0
	cmp	w8, #11
	b.eq	L3c7a8
	cmp	w8, #25
	b.ne	L3c7ac
	add	x0, x25, #8
	adrp	x1, #3534848
	add	x1, x1, #458
	bl	imp_strcmp
	cmp	w0, #0
	csel	x21, x25, x21, eq
	b	L3c7ac
L3c7a0:
	mov	x20, x25
	b	L3c7ac
L3c7a8:
	mov	x19, x25
L3c7ac:
	ldr	w8, [x25, #4]
	add	x25, x25, x8
	subs	w22, w22, #1
	b.ne	L3c768
	cbz	x19, L3ca34
	cbz	x20, L3ca34
	cbz	x21, L3ca34
	ldr	w8, [x19, #60]
	cbz	w8, L3ca30
	mov	x10, x28
	mov	w11, #0
	mov	w22, #0
	ldr	x8, [x21, #24]
	ldr	x9, [sp, #72]
	add	x8, x8, x9
	ldr	x9, [x21, #40]
	sub	x8, x8, x9
	ldr	w9, [x20, #8]
	add	x9, x8, x9
	stur	x9, [x29, #-88]
	ldr	w9, [x20, #16]
	add	x9, x8, x9
	stur	x9, [x29, #-96]
	ldr	w9, [x19, #56]
	add	x8, x8, x9
	str	x8, [sp, #56]
L3c814:
	ldr	w8, [x10]
	cmp	w8, #25
	b.ne	L3ca18
	str	w11, [sp, #44]
	str	x10, [sp, #80]
	add	x25, x10, #8
	mov	x0, x25
	adrp	x1, #3534848
	add	x1, x1, #469
	bl	imp_strcmp
	mov	w19, #80
	cbz	w0, L3c860
	mov	x0, x25
	adrp	x1, #3534848
	add	x1, x1, #476
	bl	imp_strcmp
	cbz	w0, L3c860
	ldr	x10, [sp, #80]
	b	L3ca14
L3c860:
	ldr	x10, [sp, #80]
	ldr	w8, [x10, #64]
	cbz	w8, L3ca14
	mov	x24, #0
	add	x12, x10, #72
	mov	x11, x22
	str	x12, [sp, #64]
L3c87c:
	madd	x9, x24, x19, x12
	ldr	w9, [x9, #64]
	and	w9, w9, #0xfe
	cmp	w9, #6
	b.ne	L3c9fc
	madd	x22, x24, x19, x12
	ldr	x9, [x22, #40]!
	lsr	x28, x9, #3
	cbz	x28, L3c9d4
	str	w11, [sp, #88]
	stur	wzr, [x29, #-100]
	str	wzr, [sp, #92]
	mov	x21, #0
	ldr	w8, [x22, #28]
	ldr	x9, [sp, #56]
	add	x20, x9, x8, lsl #2
	ldur	x8, [x22, #-8]
	ldr	x9, [sp, #72]
	add	x25, x8, x9
	mov	w10, #1073741824
L3c8cc:
	ldr	w8, [x20, x21, lsl #2]
	cmp	w8, w26
	ccmp	w8, w27, #4, ne
	ccmp	w8, w10, #4, ne
	b.ne	L3c8f0
L3c8e0:
	add	x21, x21, #1
	cmp	x21, x28
	b.ne	L3c8cc
	b	L3c9e0
L3c8f0:
	cbz	x23, L3c8e0
	lsl	x8, x8, #4
	ldur	x9, [x29, #-88]
	ldr	w8, [x9, x8]
	ldur	x9, [x29, #-96]
	add	x8, x9, x8
	ldrb	w9, [x8]
	cmp	w9, #95
	b.ne	L3c8e0
	add	x27, x8, #1
	mov	x19, x23
	mov	x26, x23
	ldr	x23, [sp, #96]
L3c924:
	ldur	x1, [x23, #-8]
	mov	x0, x27
	bl	imp_strcmp
	cbz	w0, L3c950
	add	x23, x23, #24
	subs	x26, x26, #1
	b.ne	L3c924
	mov	x23, x19
	mov	w26, #-2147483648
	mov	w27, #-1073741824
	b	L3c9cc
L3c950:
	ldr	x8, [x25, x21, lsl #3]
	ldr	x9, [x23]
	cmp	x8, x9
	mov	w26, #-2147483648
	mov	w27, #-1073741824
	b.eq	L3c9c8
	ldr	w8, [sp, #92]
	cbnz	w8, L3c994
	adrp	x8, #3735552
	ldr	x8, [x8, #1312]
	ldr	w0, [x8]
	ldr	x2, [x22]
	mov	x1, x25
	mov	w3, #0
	mov	w4, #19
	bl	imp_vm_protect
	cbnz	w0, L3c9dc
L3c994:
	ldr	x8, [x23, #8]
	cbz	x8, L3c9ac
	ldr	x9, [x8]
	cbnz	x9, L3c9ac
	ldr	x9, [x25, x21, lsl #3]
	str	x9, [x8]
L3c9ac:
	ldr	x8, [x23]
	str	x8, [x25, x21, lsl #3]
	ldur	w8, [x29, #-100]
	add	w8, w8, #1
	stur	w8, [x29, #-100]
	mov	w8, #1
	str	w8, [sp, #92]
L3c9c8:
	mov	x23, x19
L3c9cc:
	mov	w10, #1073741824
	b	L3c8e0
L3c9d4:
	mov	w9, #0
	b	L3c9f8
L3c9dc:
	mov	x23, x19
L3c9e0:
	ldr	x10, [sp, #80]
	ldr	w8, [x10, #64]
	mov	w19, #80
	ldr	w11, [sp, #88]
	ldr	x12, [sp, #64]
	ldur	w9, [x29, #-100]
L3c9f8:
	add	w11, w9, w11
L3c9fc:
	add	x24, x24, #1
	cmp	x24, w8, uxtw
	b.lo	L3c87c
	mov	x22, x11
	ldr	x8, [sp, #48]
	ldr	w24, [x8, #16]
L3ca14:
	ldr	w11, [sp, #44]
L3ca18:
	add	w11, w11, #1
	ldr	w8, [x10, #4]
	add	x10, x10, x8
	cmp	w11, w24
	b.lo	L3c814
	b	L3ca34
L3ca30:
	mov	w22, #0
L3ca34:
	ldp	w24, w21, [sp, #36]
	add	w21, w22, w21
	ldp	x20, x19, [sp, #16]
	ldr	w22, [sp, #12]
L3ca44:
	add	w24, w24, #1
	cmp	w24, w22
	b.ne	L3c6d8
	b	L3ca58
L3ca54:
	mov	w21, #0
L3ca58:
	mov	x0, x21
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	add	sp, sp, #224
	ret

// @function 3ca7c   
sub_3ca7c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4149248
	ldr	x8, [x8, #3720]
	cmn	x8, #1
	b.ne	L3caa4
L3ca94:
	adrp	x8, #4149248
	ldrb	w0, [x8, #3712]
	ldp	x29, x30, [sp], #16
	ret
L3caa4:
	adrp	x0, #4149248
	add	x0, x0, #3720
	adrp	x1, #3801088
	add	x1, x1, #600
	bl	imp_dispatch_once
	b	L3ca94

// @function 3cabc   
sub_3cabc:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	x9, #0
	mov	x8, #899
	movk	x8, #29597, lsl #16
	movk	x8, #4016, lsl #32
	movk	x8, #5221, lsl #48
	mov	x10, #435
	movk	x10, #256, lsl #32
	adrp	x11, #3534848
	add	x11, x11, #489
L3cae8:
	ldrb	w12, [x11, x9]
	eor	x8, x8, x12
	mul	x8, x8, x10
	add	x9, x9, #1
	cmp	x9, #112
	b.ne	L3cae8
	mov	x9, #13552
	movk	x9, #336, lsl #16
	movk	x9, #1883, lsl #32
	movk	x9, #28134, lsl #48
	cmp	x8, x9
	cset	w8, eq
	adrp	x9, #4149248
	strb	w8, [x9, #3712]
	b.eq	L3cb40
	adrp	x8, #4112384
	ldr	x0, [x8, #2560]
	adrp	x8, #4087808
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3850240  // str "brand: authorship line changed \u2014 features off"
	add	x2, x2, #1984
	bl	imp_objc_msgSend
L3cb40:
	ldp	x29, x30, [sp], #16
	ret

// @function 3cb48   
sub_3cb48:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	adrp	x8, #3735552
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	ldr	x8, [x0, #32]
	add	x8, x8, x2
	str	x8, [x0, #32]
	cbz	x2, L3cd54
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	ldr	x14, [x0, #104]
	add	x23, x0, #43
	mov	x24, sp
	add	x25, x24, #36
	mov	w26, #64
	adrp	x27, #2244608
	add	x27, x27, #2624
L3cbb0:
	sub	x8, x26, x14
	cmp	x8, x19
	csel	x22, x19, x8, hi
	add	x8, x21, x14
	add	x0, x8, #40
	mov	x1, x20
	mov	x2, x22
	bl	imp_memcpy
	ldr	x8, [x21, #104]
	add	x14, x22, x8
	str	x14, [x21, #104]
	add	x20, x20, x22
	sub	x19, x19, x22
	cmp	x14, #64
	b.ne	L3cd50
	mov	x8, #0
L3cbf0:
	add	x9, x23, x8
	ldur	w9, [x9, #-3]
	rev	w9, w9
	str	w9, [x24, x8]
	add	x8, x8, #4
	cmp	x8, #64
	b.ne	L3cbf0
	mov	x8, #0
	ldr	w9, [sp]
L3cc14:
	add	x10, x25, x8
	ldr	w11, [x10]
	add	w9, w11, w9
	ldur	w11, [x10, #-32]
	ror	w12, w11, #18
	eor	w12, w12, w11, lsr #3
	eor	w12, w12, w11, ror #7
	ldr	w13, [x10, #20]
	ror	w14, w13, #19
	eor	w14, w14, w13, lsr #10
	eor	w13, w14, w13, ror #17
	add	w9, w9, w12
	add	w9, w9, w13
	str	w9, [x10, #28]
	add	x8, x8, #4
	mov	x9, x11
	cmp	x8, #192
	b.ne	L3cc14
	mov	x14, #0
	ldp	w8, w9, [x21]
	ldp	w10, w11, [x21, #8]
	ldp	w12, w13, [x21, #16]
	mov	x4, x8
	mov	x2, x9
	mov	x0, x10
	mov	x5, x11
	ldp	w16, w15, [x21, #24]
	mov	x7, x15
	mov	x22, x16
	mov	x28, x13
	mov	x6, x12
L3cc90:
	mov	x3, x6
	mov	x1, x28
	mov	x17, x22
	ror	w6, w6, #6
	eor	w6, w6, w3, ror #11
	and	w22, w3, w28
	bic	w28, w17, w3
	orr	w22, w28, w22
	ldr	w28, [x27, x14]
	ldr	w30, [x24, x14]
	eor	w6, w6, w3, ror #25
	add	w7, w28, w7
	add	w7, w7, w22
	add	w7, w7, w30
	add	w7, w7, w6
	add	w6, w7, w5
	mov	x5, x0
	mov	x0, x2
	mov	x2, x4
	ror	w4, w4, #2
	eor	w4, w4, w2, ror #13
	eor	w4, w4, w2, ror #22
	eor	w22, w5, w0
	and	w22, w22, w2
	and	w28, w5, w0
	eor	w22, w22, w28
	add	w4, w22, w4
	add	w4, w4, w7
	add	x14, x14, #4
	mov	x7, x17
	mov	x22, x1
	mov	x28, x3
	cmp	x14, #256
	b.ne	L3cc90
	mov	x14, #0
	add	w8, w4, w8
	add	w9, w2, w9
	stp	w8, w9, [x21]
	add	w8, w0, w10
	add	w9, w5, w11
	stp	w8, w9, [x21, #8]
	add	w8, w6, w12
	add	w9, w3, w13
	stp	w8, w9, [x21, #16]
	add	w8, w1, w16
	add	w9, w17, w15
	stp	w8, w9, [x21, #24]
	str	xzr, [x21, #104]
L3cd50:
	cbnz	x19, L3cbb0
L3cd54:
	ldur	x8, [x29, #-96]
	adrp	x9, #3735552
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L3cd8c
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
L3cd8c:
	bl	imp___stack_chk_fail

// @function 3cd90   
sub_3cd90:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	mov	x19, x0
	ldr	x8, [x0, #32]
	lsl	x21, x8, #3
	mov	w8, #128
	strb	w8, [sp, #15]
	add	x1, sp, #15
	mov	w2, #1
	bl	sub_3cb48
	strb	wzr, [sp, #14]
L3cdcc:
	ldr	x8, [x19, #104]
	cmp	x8, #56
	b.eq	L3cdec
	add	x1, sp, #14
	mov	x0, x19
	mov	w2, #1
	bl	sub_3cb48
	b	L3cdcc
L3cdec:
	dup	v0.2d, x21
	adrp	x8, #2244608
	ldr	q1, [x8, #2496]
	neg	v1.2d, v1.2d
	ushl	v1.2d, v0.2d, v1.2d
	nop
	ldr	q2, [x8, #2512]
	neg	v2.2d, v2.2d
	ushl	v2.2d, v0.2d, v2.2d
	nop
	ldr	q3, [x8, #2528]
	neg	v3.2d, v3.2d
	ushl	v3.2d, v0.2d, v3.2d
	nop
	ldr	q4, [x8, #2544]
	neg	v4.2d, v4.2d
	ushl	v0.2d, v0.2d, v4.2d
	xtn	v0.2s, v0.2d
	xtn2	v0.4s, v3.2d
	xtn	v2.2s, v2.2d
	xtn2	v2.4s, v1.2d
	xtn	v1.4h, v2.4s
	xtn2	v1.8h, v0.4s
	xtn	v0.8b, v1.8h
	str	d0, [sp]
	mov	x1, sp
	mov	x0, x19
	mov	w2, #8
	bl	sub_3cb48
	mov	x8, #0
	add	x9, x20, #1
L3ce68:
	add	x10, x19, x8
	ldrb	w11, [x10, #3]
	add	x12, x9, x8
	sturb	w11, [x12, #-1]
	ldrh	w11, [x10, #2]
	strb	w11, [x12]
	ldr	w11, [x10]
	lsr	w11, w11, #8
	strb	w11, [x12, #1]
	ldr	w10, [x10]
	strb	w10, [x12, #2]
	add	x8, x8, #4
	cmp	x8, #32
	b.ne	L3ce68
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 3ceb4   
sub_3ceb4:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	adrp	x8, #3735552
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	cbz	x0, L3d0b4
	mov	x22, x0
	ldr	w8, [x0]
	mov	w9, #64207
	movk	w9, #65261, lsl #16
	cmp	w8, w9
	b.ne	L3d0b4
	adrp	x8, #2244608
	ldr	q0, [x8, #2464]
	nop
	ldr	q1, [x8, #2480]
	stp	q0, q1, [sp, #96]
	str	xzr, [sp, #128]
	str	xzr, [sp, #200]
	ldr	w8, [x22, #16]
	cbz	w8, L3d0f0
	mov	x20, x2
	mov	x21, x1
	str	x3, [sp, #8]
	mov	w8, #0
	mov	w26, #0
	add	x27, x22, #32
	mov	w12, #24415
	movk	w12, #17748, lsl #16
	mov	w13, #22597
	movk	w13, #84, lsl #16
	adrp	x9, #2244608
	ldr	q0, [x9, #2560]
	nop
	ldr	q1, [x9, #2576]
	nop
	ldr	q2, [x9, #2592]
	nop
	ldr	q3, [x9, #2608]
	mov	w28, #67108862
	neg	v4.2d, v0.2d
	neg	v0.2d, v1.2d
	stp	q0, q4, [sp, #48]
	neg	v1.2d, v2.2d
	neg	v0.2d, v3.2d
	stp	q0, q1, [sp, #16]
L3cf88:
	ldr	w10, [x27, #4]
	cmp	w10, #8
	b.lo	L3d0f8
	ldr	w9, [x27]
	cmp	w9, #25
	b.ne	L3d088
	ldr	w9, [x27, #8]
	eor	w9, w9, w12
	ldur	w11, [x27, #11]
	eor	w11, w11, w13
	orr	w9, w9, w11
	cbnz	w9, L3d088
	ldr	w9, [x27, #64]
	cbz	w9, L3d088
	mov	x19, #0
	add	x23, x27, #72
L3cfc8:
	ldr	x24, [x23, #40]
	sub	x10, x24, #1
	cmp	x10, x28
	b.hi	L3d064
	cbz	w20, L3cfe8
	ldr	x8, [x23, #32]
	add	x25, x8, x21
	b	L3cff0
L3cfe8:
	ldr	w8, [x23, #48]
	add	x25, x22, x8
L3cff0:
	add	x0, sp, #96
	mov	x1, x23
	mov	w2, #16
	bl	sub_3cb48
	dup	v0.2d, x24
	ldp	q2, q1, [sp, #48]
	ushl	v1.2d, v0.2d, v1.2d
	ushl	v2.2d, v0.2d, v2.2d
	ldp	q4, q3, [sp, #16]
	ushl	v3.2d, v0.2d, v3.2d
	ushl	v0.2d, v0.2d, v4.2d
	xtn	v0.2s, v0.2d
	xtn2	v0.4s, v3.2d
	xtn	v2.2s, v2.2d
	xtn2	v2.4s, v1.2d
	xtn	v1.4h, v2.4s
	xtn2	v1.8h, v0.4s
	xtn	v0.8b, v1.8h
	str	d0, [sp, #88]
	add	x0, sp, #96
	add	x1, sp, #88
	mov	w2, #8
	bl	sub_3cb48
	add	x0, sp, #96
	mov	x1, x25
	mov	x2, x24
	bl	sub_3cb48
	ldr	w9, [x27, #64]
	mov	w8, #1
L3d064:
	add	x19, x19, #1
	add	x23, x23, #80
	cmp	x19, w9, uxtw
	b.lo	L3cfc8
	ldr	w10, [x27, #4]
	mov	w12, #24415
	movk	w12, #17748, lsl #16
	mov	w13, #22597
	movk	w13, #84, lsl #16
L3d088:
	add	x27, x27, w10, uxtw
	add	w26, w26, #1
	ldr	w9, [x22, #16]
	cmp	w26, w9
	b.lo	L3cf88
	cbz	w8, L3d0f0
	add	x0, sp, #96
	ldr	x1, [sp, #8]
	bl	sub_3cd90
	mov	w0, #0
	b	L3d0b8
L3d0b4:
	mov	w0, #1
L3d0b8:
	ldur	x8, [x29, #-96]
	adrp	x9, #3731456
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L3d100
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret
L3d0f0:
	mov	w0, #2
	b	L3d0b8
L3d0f8:
	mov	w0, #3
	b	L3d0b8
L3d100:
	bl	imp___stack_chk_fail

// @function 3d104   
sub_3d104:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x19, #4145152
	ldrb	w8, [x19, #3736]
	tbz	w8, #0, L3d134
	adrp	x8, #4128768
	ldrb	w0, [x8, #1212]
	cbz	w0, L3d14c
L3d128:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L3d134:
	bl	sub_3d168
	adrp	x8, #4128768
	strb	w0, [x8, #1212]
	mov	w8, #1
	strb	w8, [x19, #3736]
	cbnz	w0, L3d128
L3d14c:
	adrp	x0, #3731456
	ldr	x0, [x0, #808]
	adrp	x1, #3796992
	add	x1, x1, #632
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_dispatch_async

// @function 3d168   
sub_3d168:
	sub	sp, sp, #160
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	adrp	x8, #3731456
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	adr	x0, #3404
	nop
	add	x1, sp, #56
	bl	imp_dladdr
	cbz	w0, L3d1d8
	ldr	x19, [sp, #64]
	cbz	x19, L3d1d8
	bl	imp__dyld_image_count
	cbz	w0, L3d1d8
	mov	x20, x0
	mov	w21, #0
L3d1bc:
	mov	x0, x21
	bl	imp__dyld_get_image_header
	cmp	x19, x0
	b.eq	L3d22c
	add	w21, w21, #1
	cmp	w20, w21
	b.ne	L3d1bc
L3d1d8:
	adrp	x8, #4108288
	ldr	x0, [x8, #2560]
	adrp	x8, #4083712
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3846144  // str "integrity: self image not found \u2014 allow"
	add	x2, x2, #2016
L3d1f0:
	bl	imp_objc_msgSend
	mov	w22, #1
L3d1f8:
	ldur	x8, [x29, #-56]
	adrp	x9, #3731456
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L3d528
	mov	x0, x22
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	add	sp, sp, #160
	ret
L3d22c:
	mov	x0, x21
	bl	imp__dyld_get_image_vmaddr_slide
	mov	x1, x0
	add	x3, sp, #56
	mov	x0, x19
	mov	w2, #1
	bl	sub_3ceb4
	cbz	w0, L3d268
	adrp	x8, #4108288
	ldr	x0, [x8, #2560]
	adrp	x8, #4083712
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3846144  // str "integrity: __TEXT hash failed \u2014 allow"
	add	x2, x2, #2048
	b	L3d1f0
L3d268:
	adrp	x8, #4108288
	ldr	x0, [x8, #2624]
	adrp	x8, #4083712
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4083712
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adrp	x2, #3846144  // str "SkyTokBuildSignature"
	add	x2, x2, #2080
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4108288
	ldr	x0, [x8, #2632]
	adrp	x8, #4083712
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4083712
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L3d498
	adrp	x8, #4083712
	ldr	x21, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L3d498
	adrp	x24, #4108288
	ldr	x0, [x24, #2888]
	bl	imp_objc_alloc
	adrp	x8, #4091904
	ldr	x1, [x8, #368]  // sel initWithBase64EncodedString:options:
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L3d4bc
	adrp	x8, #3731456
	ldr	x8, [x8, #1224]
	adrp	x9, #3731456
	ldr	x9, [x9, #1232]
	adrp	x10, #3731456
	ldr	x10, [x10, #1200]
	ldr	x8, [x8]
	ldr	x10, [x10]
	stp	x8, x10, [sp, #8]
	adrp	x8, #3731456
	ldr	x8, [x8, #1208]
	ldr	x9, [x9]
	ldr	x8, [x8]
	stp	x9, x8, [sp, #32]
	adrp	x8, #3731456
	ldr	x8, [x8, #1216]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #4108288
	ldr	x0, [x8, #2576]
	adrp	x8, #4083712
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #256
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #48]
	adrp	x8, #4108288
	ldr	x0, [x8, #2584]
	adrp	x8, #4083712
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #32
	add	x3, sp, #8
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	str	xzr, [sp]
	ldr	x0, [x24, #2888]
	adrp	x8, #4091904
	ldr	x23, [x8, #376]  // sel dataWithBytes:length:
	adrp	x2, #2240512
	add	x2, x2, #2880
	mov	x1, x23
	mov	w3, #65
	bl	imp_objc_msgSend
	mov	x2, sp
	mov	x1, x21
	bl	imp_SecKeyCreateWithData
	cbz	x0, L3d4e0
	mov	x22, x0
	ldr	x0, [x24, #2888]
	add	x2, sp, #56
	mov	x1, x23
	mov	w3, #32
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3731456
	ldr	x8, [x8, #1264]
	ldr	x1, [x8]
	mov	x4, sp
	mov	x0, x22
	mov	x2, x23
	mov	x3, x20
	bl	imp_SecKeyVerifySignature
	mov	x24, x0
	mov	x0, x22
	bl	imp_CFRelease
	ldr	x0, [sp]
	cbz	x0, L3d45c
	bl	imp_CFRelease
	str	xzr, [sp]
L3d45c:
	cmp	w24, #0
	cset	w22, ne
	adrp	x8, #4108288
	ldr	x0, [x8, #2560]
	adrp	x8, #4083712
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x8, #3846144  // str "integrity: verified"
	add	x8, x8, #2240
	adrp	x9, #3846144  // str "integrity: signature MISMATCH \u2014 BLOCK"
	add	x9, x9, #2208
	csel	x2, x9, x8, eq
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	L3d50c
L3d498:
	adrp	x8, #4108288
	ldr	x0, [x8, #2560]
	adrp	x8, #4083712
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3846144  // str "integrity: build has no signature \u2014 BLOCK"
	add	x2, x2, #2112
	bl	imp_objc_msgSend
	mov	w22, #0
	b	L3d51c
L3d4bc:
	adrp	x8, #4108288
	ldr	x0, [x8, #2560]
	adrp	x8, #4083712
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3846144  // str "integrity: signature unreadable \u2014 BLOCK"
	add	x2, x2, #2144
	bl	imp_objc_msgSend
	mov	w22, #0
	b	L3d514
L3d4e0:
	ldr	x0, [sp]
	cbz	x0, L3d4ec
	bl	imp_CFRelease
L3d4ec:
	adrp	x8, #4108288
	ldr	x0, [x8, #2560]
	adrp	x8, #4083712
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3846144  // str "integrity: pubkey import failed \u2014 allow"
	add	x2, x2, #2176
	bl	imp_objc_msgSend
	mov	w22, #1
L3d50c:
	mov	x0, x21
	bl	imp_objc_release
L3d514:
	mov	x0, x20
	bl	imp_objc_release
L3d51c:
	mov	x0, x19
	bl	imp_objc_release
	b	L3d1f8
L3d528:
	bl	imp___stack_chk_fail

// @function 3d52c   
sub_3d52c:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #432
	adrp	x8, #3731456
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #4145152
	ldr	x8, [x8, #3728]
	cbnz	x8, L3de98
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
	adrp	x8, #4108288
	ldr	x0, [x8, #2992]
	adrp	x8, #4087808
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4087808
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4083712
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #176
	sub	x3, x29, #256
	mov	x0, x20
	str	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, #0
	cbz	x0, L3d6b8
	ldr	x8, [sp, #192]
	ldr	x26, [x8]
	adrp	x8, #4083712
	adrp	x9, #4083712
	adrp	x10, #4087808
	adrp	x28, #4108288
L3d5fc:
	mov	x27, #0
	ldr	x22, [x8, #2928]
	ldr	x23, [x9, #2936]
	ldr	x24, [x10, #1520]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L3d614:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L3d62c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L3d62c:
	ldr	x8, [sp, #184]
	ldr	x25, [x8, x27, lsl #3]
	ldr	x0, [x28, #3000]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L3d67c
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x19, x25
	cbz	x0, L3d6b4
L3d67c:
	add	x27, x27, #1
	cmp	x21, x27
	b.ne	L3d614
	add	x2, sp, #176
	sub	x3, x29, #256
	mov	x0, x20
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #4083712
	adrp	x9, #4083712
	adrp	x10, #4087808
	cbnz	x0, L3d5fc
	b	L3d6b8
L3d6b4:
	mov	x19, x25
L3d6b8:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4108288
	ldr	x0, [x8, #3424]
	bl	imp_objc_alloc
	mov	x20, x0
	cbz	x19, L3d6f0
	adrp	x8, #4091904
	ldr	x1, [x8, #384]  // sel initWithWindowScene:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x24, x0
	b	L3d738
L3d6f0:
	adrp	x8, #4108288
	ldr	x0, [x8, #3368]
	adrp	x8, #4087808
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4083712
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	adrp	x8, #4083712
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
L3d738:
	adrp	x8, #3731456
	ldr	x8, [x8, #712]
	ldr	d0, [x8]
	adrp	x8, #2240512
	ldr	d1, [x8, #2344]
	fadd	d0, d0, d1
	adrp	x8, #4091904
	ldr	x1, [x8, #392]  // sel setWindowLevel:
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #4108288
	ldr	x0, [x8, #2696]
	mov	x25, x8
	adrp	x8, #4083712
	ldr	x21, [x8, #4008]  // sel blackColor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4083712
	ldr	x22, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x24
	str	x24, [sp, #152]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4108288
	ldr	x0, [x8, #3104]
	adrp	x8, #4083712
	ldr	x20, [x8, #3184]  // sel new
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x0, [x25, #2696]
	mov	x27, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4083712
	ldr	x1, [x8, #3176]  // sel view
	str	x1, [sp, #48]
	mov	x0, x23
	mov	x25, x23
	str	x23, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4091904
	ldr	x1, [x8, #400]  // sel setRootViewController:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #4108288
	ldr	x0, [x8, #2656]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #4083712
	ldr	x21, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x1, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4083712
	ldr	x26, [x8, #3192]  // sel setText:
	adrp	x2, #3846144  // str "\u041d\u0435\u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u0430\u044f \u0441\u0431\u043e\u0440\u043a\u0430"
	add	x2, x2, #2272
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	x0, [x27, #2696]
	adrp	x8, #4087808
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4083712
	ldr	x25, [x8, #3072]  // sel setTextColor:
	mov	x0, x24
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x22, #4108288
	ldr	x0, [x22, #3112]
	adrp	x8, #3731456
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #4087808
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #22.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4083712
	ldr	x27, [x8, #3056]  // sel setFont:
	mov	x0, x24
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4083712
	ldr	x28, [x8, #3040]  // sel setTextAlignment:
	mov	x0, x24
	mov	x23, x24
	str	x24, [sp, #168]
	mov	x1, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4083712
	ldr	x24, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x23
	mov	x1, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4108288
	ldr	x0, [x8, #2656]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x1, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x2, #3846144  // str "\u041a\u043e\u0434 \u044d\u0442\u043e\u0439 \u0441\u0431\u043e\u0440\u043a\u0438 SkyTok \u0431\u044b\u043b \u0438\u0437\u043c\u0435\u043d\u0451\u043d, \u043f\u043e\u044d\u0442\u043e\u043c\u0443 \u043e\u043d\u0430 \u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0430.\n\n\u0421\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b \u0442\u043e\u043b\u044c\u043a\u043e \u0447\u0435\u0440\u0435\u0437 SkyStore."
	add	x2, x2, #2304
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #4108288
	ldr	x0, [x8, #2696]
	adrp	x8, #4087808
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2240512
	ldr	d0, [x8, #1568]
	fmov	d1, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, #3112]
	adrp	x8, #4091904
	ldr	x1, [x8, #408]  // sel systemFontOfSize:
	fmov	d8, #16.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x26, [sp, #160]
	mov	x0, x26
	ldr	x25, [sp, #48]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4083712
	ldr	x21, [x8, #3032]  // sel addSubview:
	mov	x1, x21
	ldr	x24, [sp, #168]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x25
	mov	x22, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4108288
	ldr	x8, [x8, #2712]
	str	x8, [sp, #112]
	adrp	x8, #4083712
	ldr	x20, [x8, #3408]  // sel centerYAnchor
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #136]
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #128]
	adrp	x8, #4083712
	ldr	x20, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	mov	x8, #-4592545720011063296
	fmov	d0, x8
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	str	x0, [sp, #240]
	adrp	x8, #4083712
	ldr	x27, [x8, #3344]  // sel leadingAnchor
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #96]
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #88]
	mov	x8, #4629700416936869888
	fmov	d9, x8
	mov	x0, x21
	mov	x1, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	str	x0, [sp, #248]
	adrp	x8, #4083712
	ldr	x28, [x8, #3360]  // sel trailingAnchor
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #64]
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #56]
	mov	x8, #-4593671619917905920
	fmov	d10, x8
	mov	x0, x21
	mov	x1, x20
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	str	x0, [sp, #256]
	adrp	x8, #4083712
	ldr	x1, [x8, #3328]  // sel topAnchor
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #32]
	adrp	x8, #4083712
	ldr	x1, [x8, #3352]  // sel bottomAnchor
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #24]
	mov	x0, x21
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	str	x0, [sp, #264]
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #8]
	mov	x21, x26
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x24
	mov	x1, x20
	mov	x2, x27
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #272]
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x24
	mov	x1, x20
	mov	x2, x28
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #280]
	adrp	x8, #4108288
	ldr	x0, [x8, #2592]
	adrp	x8, #4083712
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #240
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4083712
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #112]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #8]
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
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	adrp	x8, #4083712
	ldr	x1, [x8, #3160]  // sel setHidden:
	ldr	x20, [sp, #152]
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4091904
	ldr	x1, [x8, #416]  // sel makeKeyAndVisible
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4145152
	ldr	x0, [x8, #3728]
	str	x20, [x8, #3728]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L3de98:
	ldur	x8, [x29, #-128]
	adrp	x9, #3731456
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L3ded8
	add	sp, sp, #432
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L3ded8:
	bl	imp___stack_chk_fail

// @function 3dedc   
sub_3dedc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x19, #4145152
	ldrb	w8, [x19, #3736]
	cmp	w8, #1
	b.ne	L3df04
	adrp	x8, #4128768
	ldrb	w0, [x8, #1212]
	b	L3df18
L3df04:
	bl	sub_3d168
	adrp	x8, #4128768
	strb	w0, [x8, #1212]
	mov	w8, #1
	strb	w8, [x19, #3736]
L3df18:
	cmp	w0, #0
	cset	w0, ne
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 3df2c   
sub_3df2c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	x0, #0
	mov	w1, #24064
	movk	w1, #45776, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #3731456
	ldr	x1, [x1, #808]
	adrp	x2, #3796992
	add	x2, x2, #664
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_after

// @function 3df5c   
sub_3df5c:
	b	sub_3d104

// @function 3df60   
sub_3df60:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x23, #4128768
	ldr	w8, [x23, #1216]
	tbz	w8, #31, L3e0c0
	adrp	x8, #4108288
	ldr	x0, [x8, #2904]
	adrp	x8, #4087808
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4108288
	ldr	x0, [x8, #2624]
	adrp	x8, #4083712
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4083712
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adrp	x2, #3825664  // str "SkyTokDisplayVersion"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4108288
	ldr	x0, [x8, #2632]
	adrp	x8, #4083712
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L3e04c
	adrp	x8, #4079616
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x21, #3821568  // str "2.1.67"
	add	x21, x21, #4064
	cbz	x0, L3e054
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #24
	csel	x21, x20, x21, lo
	b	L3e054
L3e04c:
	adrp	x21, #3821568  // str "2.1.67"
	add	x21, x21, #4064
L3e054:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4079616
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3842048  // str "cld.versionGate.revoked."
	add	x0, x0, #2880
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4079616
	ldr	x1, [x8, #2784]  // sel boolForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	str	w0, [x23, #1216]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	w8, [x23, #1216]
L3e0c0:
	cmp	w8, #1
	b.ne	L3e0e0
	mov	w0, #1
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
L3e0e0:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	sub_3e0f4

// @function 3e0f4   
sub_3e0f4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x19, #4124672
	ldr	w8, [x19, #1220]
	tbz	w8, #31, L3e12c
	bl	sub_3f630
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w8, ne
	str	w8, [x19, #1220]
	bl	imp_objc_release
	ldr	w8, [x19, #1220]
L3e12c:
	cmp	w8, #1
	cset	w0, eq
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 3e1d8   
sub_3e1d8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	ldr	x0, [x0, #32]
	adrp	x8, #4079616
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #0
	bl	imp_objc_msgSend
	cbz	w19, L3e20c
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_3e218
L3e20c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 3e218   
sub_3e218:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4104192
	ldr	x19, [x8, #3408]
	nop
	ldr	x0, [x8, #2792]
	adrp	x8, #4079616
	ldr	x1, [x8, #3944]  // sel URLWithString:
	adrp	x2, #3842048  // str "https://skytok.site/releases.json"
	add	x2, x2, #1408
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4087808
	ldr	x1, [x8, #336]  // sel requestWithURL:cachePolicy:timeoutInterval:
	fmov	d0, #20.00000000
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4104192
	ldr	x0, [x8, #2800]
	adrp	x8, #4079616
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4083712
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	adrp	x3, #3792896
	add	x3, x3, #792
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 3e464   
sub_3e464:
	ldr	x0, [x0, #32]
	adrp	x8, #4083712
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	b	imp_objc_msgSend

// @function 3e478   
sub_3e478:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #4079616
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4141056
	ldr	x0, [x8, #3744]
	ldr	x9, [x19, #32]
	cmp	x0, x9
	b.eq	L3e4bc
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L3e4bc:
	str	xzr, [x8, #3744]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 3e4cc   
sub_3e4cc:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #992
	adrp	x8, #3727360
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-120]
	adrp	x8, #4141056
	ldr	x8, [x8, #3744]
	cbnz	x8, L3f5f0
	bl	sub_3df60
	cbz	w0, L3f5f0
	add	x8, sp, #496
	movi	v0.16b, #0
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [sp, #496]
	adrp	x8, #4104192
	ldr	x0, [x8, #2992]
	adrp	x8, #4083712
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4083712
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4079616
	ldr	x19, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #496
	sub	x3, x29, #248
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L3e8d0
	str	x19, [sp, #384]
	mov	x19, #0
	ldr	x8, [sp, #512]
	ldr	x25, [x8]
	adrp	x8, #4079616
	adrp	x9, #4079616
	adrp	x10, #4083712
	adrp	x27, #4104192
L3e5a8:
	mov	x26, #0
	ldr	x23, [x8, #2928]
	ldr	x22, [x9, #2936]
	ldr	x21, [x10, #1520]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L3e5c0:
	ldr	x8, [sp, #512]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L3e5d8
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L3e5d8:
	ldr	x8, [sp, #504]
	ldr	x24, [x8, x26, lsl #3]
	ldr	x0, [x27, #3000]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L3e628
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x19, x24
	cbz	x0, L3e660
L3e628:
	add	x26, x26, #1
	cmp	x28, x26
	b.ne	L3e5c0
	add	x2, sp, #496
	sub	x3, x29, #248
	mov	x0, x20
	ldr	x1, [sp, #384]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #4079616
	adrp	x9, #4079616
	adrp	x10, #4083712
	cbnz	x0, L3e5a8
	b	L3e664
L3e660:
	mov	x19, x24
L3e664:
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L3f5f0
	adrp	x8, #4104192
	ldr	x0, [x8, #3424]
	bl	imp_objc_alloc
	adrp	x8, #4087808
	ldr	x1, [x8, #384]  // sel initWithWindowScene:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x8, #3727360
	ldr	x8, [x8, #712]
	ldr	d0, [x8]
	adrp	x8, #2236416
	ldr	d1, [x8, #2952]
	fadd	d0, d0, d1
	adrp	x8, #4087808
	ldr	x1, [x8, #392]  // sel setWindowLevel:
	bl	imp_objc_msgSend
	adrp	x25, #4104192
	ldr	x0, [x25, #2696]
	adrp	x8, #4079616
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4079616
	ldr	x21, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x27
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4104192
	ldr	x0, [x8, #3104]
	adrp	x8, #4079616
	ldr	x1, [x8, #3184]  // sel new
	str	x1, [sp, #352]
	bl	imp_objc_msgSend
	mov	x28, x0
	ldr	x0, [x25, #2696]
	adrp	x8, #4083712
	ldr	x20, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #2236416
	ldr	d0, [x8, #2960]
	nop
	ldr	d1, [x8, #2968]
	nop
	ldr	d2, [x8, #2976]
	nop
	ldr	d3, [x8, #2984]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x28
	str	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4087808
	ldr	x1, [x8, #400]  // sel setRootViewController:
	str	x27, [sp, #328]
	mov	x0, x27
	str	x28, [sp, #360]
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #4104192
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x21, x0
	adrp	x8, #4104192
	ldr	x24, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #4083712
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	mov	x8, #4632796641680687104
	fmov	d0, x8
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4083712
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #3842048  // str "cloud.bolt.fill"
	add	x2, x2, #2432
	mov	x0, x24
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #3088]  // sel initWithImage:
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x25, #2696]
	adrp	x8, #2236416
	ldr	d0, [x8, #2992]
	nop
	ldr	d1, [x8, #3000]
	nop
	ldr	d2, [x8, #3008]
	fmov	d3, #1.00000000
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4079616
	ldr	x24, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	str	x21, [sp, #376]
	mov	x0, x21
	mov	x1, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	bl	sub_3e0f4
	str	w0, [sp, #344]
	cbz	w0, L3e8d8
	bl	sub_3f630
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x21, #3842048  // str "\u0411\u0435\u0442\u0430 \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0430\u0432\u0448\u0438\u0445"
	add	x21, x21, #2496
	b	L3e8e4
L3e8d0:
	mov	x0, x20
	b	L3f5ec
L3e8d8:
	mov	x28, #0
	adrp	x21, #3842048  // str "\u042d\u0442\u0430 \u0432\u0435\u0440\u0441\u0438\u044f \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u0442\u0441\u044f"
	add	x21, x21, #2528
L3e8e4:
	adrp	x8, #4079616
	ldr	x20, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3842048  // str "verify_required"
	add	x2, x2, #2464
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #4104192
	ldr	x0, [x8, #2656]
	ldr	x26, [sp, #352]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x1, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4079616
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x27
	str	x1, [sp, #272]
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #4104192
	ldr	x0, [x8, #2696]
	adrp	x8, #4083712
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x27
	str	x1, [sp, #296]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4104192
	ldr	x0, [x8, #3112]
	adrp	x8, #3727360
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #4083712
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #24.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x27
	str	x1, [sp, #288]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4079616
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	x0, x27
	str	x1, [sp, #280]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4079616
	ldr	x21, [x8, #3312]  // sel setNumberOfLines:
	str	x27, [sp, #368]
	mov	x0, x27
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4104192
	ldr	x0, [x8, #2656]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x1, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	str	w25, [sp, #352]
	str	x28, [sp, #320]
	tbz	w25, #0, L3ea3c
	adrp	x0, #3842048  // str "\u0411\u0435\u0442\u0430 SkyTok \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0443 \u0442\u0435\u0445, \u0443 \u043a\u043e\u0433\u043e \u0435\u0441\u0442\u044c \u0437\u043d\u0430\u0447\u043e\u043a \u0441\u0430\u043f\u043f\u043e\u0440\u0442\u0435\u0440\u0430, \u0438 \u0442\u043e\u043b\u044c\u043a\u043e \u043d\u0430 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0451\u043d\u043d\u043e\u043c \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0435. \u041f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438 \u0430\u043a\u043a\u0430\u0443\u043d\u0442, \u044d\u0442\u043e \u0437\u0430\u0439\u043c\u0451\u0442 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0441\u0435\u043a\u0443\u043d\u0434."
	add	x0, x0, #2560
	b	L3ea68
L3ea3c:
	adrp	x2, #3842048  // str "offline"
	add	x2, x2, #2592
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3842048  // str "\u0411\u0435\u0442\u0430 SkyTok \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u0443 \u0442\u0435\u0445, \u0443 \u043a\u043e\u0433\u043e \u0435\u0441\u0442\u044c \u0437\u043d\u0430\u0447\u043e\u043a \u0441\u0430\u043f\u043f\u043e\u0440\u0442\u0435\u0440\u0430. \u041f\u043e\u0441\u0442\u0430\u0432\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e \u0438\u0437 SkyStore \u0438\u043b\u0438 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438 SkyTok."
	add	x8, x8, #2656
	adrp	x9, #3842048  // str "\u0411\u0435\u0442\u0430 SkyTok \u0434\u0430\u0432\u043d\u043e \u043d\u0435 \u043c\u043e\u0433\u043b\u0430 \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u0434\u043e\u0441\u0442\u0443\u043f: \u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c. \u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u0441\u044c \u043a \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0443 \u0438 \u043e\u0442\u043a\u0440\u043e\u0439 TikTok \u0441\u043d\u043e\u0432\u0430."
	add	x9, x9, #2624
	cmp	w0, #0
	csel	x0, x9, x8, ne
L3ea68:
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x26, #4104192
	ldr	x20, [x26, #2632]
	adrp	x8, #4104192
	ldr	x0, [x8, #2624]
	adrp	x8, #4079616
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adrp	x2, #3821568  // str "SkyTokDisplayVersion"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x26, #2632]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L3eb18
	adrp	x8, #4079616
	ldr	x25, [x8, #2944]  // sel length
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x22, #3821568  // str "2.1.67"
	add	x22, x22, #4064
	cbz	x0, L3eb20
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #24
	csel	x22, x24, x22, lo
	b	L3eb20
L3eb18:
	adrp	x22, #3821568  // str "2.1.67"
	add	x22, x22, #4064
L3eb20:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4083712
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	ldr	w8, [sp, #344]
	str	x28, [sp, #312]
	tbz	w8, #0, L3eb58
	stp	x28, x22, [sp]
	adrp	x2, #3842048  // str "%@\n\n\u0423 \u0442\u0435\u0431\u044f \u0431\u0435\u0442\u0430 SkyTok %@. \u041f\u043e\u043a\u0430 \u0447\u0442\u043e \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u043e\u0431\u044b\u0447\u043d\u044b\u0439 TikTok \u0431\u0435\u0437 \u043c\u043e\u0434\u0430."
	add	x2, x2, #2688
	b	L3eb64
L3eb58:
	str	x22, [sp]
	adrp	x2, #3842048  // str "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u0435 SkyTok \u0434\u043e \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0435\u0439 \u0432\u0435\u0440\u0441\u0438\u0438, \u0447\u0442\u043e\u0431\u044b \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u044c \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u044c\u0441\u044f \u043c\u043e\u0434\u043e\u043c.\n\n\u0423 \u0432\u0430\u0441 SkyTok %@. \u041f\u043e\u043a\u0430 \u0447\u0442\u043e \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u043e\u0431\u044b\u0447\u043d\u044b\u0439 TikTok \u0431\u0435\u0437 \u043c\u043e\u0434\u0430."
	add	x2, x2, #2720
L3eb64:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #272]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4104192
	ldr	x0, [x8, #2696]
	adrp	x8, #4083712
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2236416
	ldr	d0, [x8, #3016]
	fmov	d1, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	ldr	x1, [sp, #296]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4104192
	ldr	x0, [x8, #3112]
	adrp	x8, #4087808
	ldr	x1, [x8, #408]  // sel systemFontOfSize:
	fmov	d0, #16.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	ldr	x1, [sp, #288]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #280]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3842048  // str "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c"
	add	x8, x8, #2784
	adrp	x9, #3842048  // str "\u041f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442"
	add	x9, x9, #2752
	ldr	w10, [sp, #352]
	cmp	w10, #0
	csel	x0, x9, x8, ne
	adrp	x8, #4087808
	add	x8, x8, #432
	adrp	x9, #4087808
	add	x9, x9, #440
	csel	x20, x8, x9, ne
	mov	w1, #1
	bl	sub_3f73c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x21, #4104192
	ldr	x0, [x21, #3432]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x3, [x20]
	adrp	x8, #4083712
	ldr	x20, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x22
	mov	x1, x20
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x0, #3842048  // str "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"
	add	x0, x0, #2816
	mov	w1, #0
	bl	sub_3f73c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x21, #3432]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4087808
	ldr	x3, [x8, #448]  // sel close
	mov	x0, x24
	mov	x1, x20
	mov	w4, #64
	bl	imp_objc_msgSend
	ldr	x0, [sp, #360]
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #432]
	stp	q0, q0, [sp, #464]
	ldr	x8, [sp, #376]
	str	x8, [sp, #672]
	ldr	x8, [sp, #368]
	str	x8, [sp, #680]
	stp	x27, x24, [sp, #336]
	str	x27, [sp, #688]
	str	x22, [sp, #352]
	str	x22, [sp, #696]
	str	x24, [sp, #704]
	adrp	x8, #4104192
	ldr	x0, [x8, #2592]
	adrp	x8, #4079616
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #672
	str	x1, [sp, #288]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #432
	add	x3, sp, #712
	ldr	x27, [sp, #384]
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L3edf0
	mov	x21, x0
	ldr	x8, [sp, #448]
	ldr	x24, [x8]
	adrp	x25, #4079616
L3ed90:
	mov	x26, #0
	ldr	x22, [x25, #3032]
L3ed98:
	ldr	x8, [sp, #448]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L3edb0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L3edb0:
	ldr	x8, [sp, #440]
	ldr	x2, [x8, x26, lsl #3]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	add	x26, x26, #1
	cmp	x26, x21
	b.lo	L3ed98
	add	x2, sp, #432
	add	x3, sp, #712
	mov	x0, x20
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L3ed90
L3edf0:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4079616
	ldr	x1, [x8, #3320]  // sel safeAreaLayoutGuide
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4104192
	ldr	x8, [x8, #2712]
	str	x8, [sp, #232]
	adrp	x8, #4079616
	ldr	x20, [x8, #3384]  // sel centerXAnchor
	ldr	x21, [sp, #376]
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #384]
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #304]
	adrp	x8, #4079616
	ldr	x1, [x8, #3392]  // sel constraintEqualToAnchor:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]
	str	x0, [sp, #560]
	adrp	x8, #4079616
	ldr	x22, [x8, #3352]  // sel bottomAnchor
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #280]
	adrp	x8, #4079616
	ldr	x28, [x8, #3328]  // sel topAnchor
	ldr	x25, [sp, #368]
	mov	x0, x25
	mov	x1, x28
	str	x28, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #272]
	adrp	x8, #4079616
	ldr	x20, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #-22.00000000
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]
	str	x0, [sp, #568]
	adrp	x8, #4079616
	ldr	x21, [x8, #3408]  // sel centerYAnchor
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #256]
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #248]
	mov	x8, #-4591138345127510016
	fmov	d0, x8
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]
	str	x0, [sp, #576]
	adrp	x8, #4079616
	ldr	x27, [x8, #3344]  // sel leadingAnchor
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #224]
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #216]
	fmov	d8, #28.00000000
	mov	x0, x21
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	str	x0, [sp, #584]
	adrp	x8, #4079616
	ldr	x26, [x8, #3360]  // sel trailingAnchor
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #200]
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #192]
	fmov	d9, #-28.00000000
	mov	x0, x21
	mov	x1, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	str	x0, [sp, #592]
	ldr	x21, [sp, #336]
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #176]
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #168]
	fmov	d0, #14.00000000
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	str	x0, [sp, #600]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #152]
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #144]
	mov	x0, x25
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	str	x0, [sp, #608]
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #128]
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #120]
	mov	x0, x21
	mov	x1, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	str	x0, [sp, #616]
	ldr	x0, [sp, #344]
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #104]
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #96]
	fmov	d0, #-20.00000000
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	str	x0, [sp, #624]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #72]
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #64]
	fmov	d8, #24.00000000
	mov	x0, x25
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	str	x0, [sp, #632]
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #40]
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #32]
	fmov	d9, #-24.00000000
	mov	x0, x25
	mov	x1, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	str	x0, [sp, #640]
	ldr	x25, [sp, #352]
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #16]
	mov	x0, x21
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #56]
	fmov	d0, #-12.00000000
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #648]
	mov	x0, x25
	mov	x22, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x21, x24
	str	x24, [sp, #80]
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x25
	mov	x1, x20
	mov	x2, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #656]
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	mov	x1, x20
	mov	x2, x26
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #664]
	adrp	x8, #4100096
	ldr	x0, [x8, #2592]
	add	x2, sp, #560
	ldr	x1, [sp, #288]
	mov	w3, #14
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #232]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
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
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldr	x0, [sp, #296]
	bl	imp_objc_release
	ldr	x0, [sp, #304]
	bl	imp_objc_release
	ldr	x0, [sp, #384]
	bl	imp_objc_release
	adrp	x8, #4079616
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	ldr	x22, [sp, #328]
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #4075520
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x0, #4136960
	add	x0, x0, #3744
	mov	x1, x22
	bl	imp_objc_storeStrong
	adrp	x8, #4100096
	ldr	x20, [x8, #2744]
	adrp	x8, #3723264
	ldr	x8, [x8, #768]
	str	x8, [sp, #392]
	adrp	x8, #2232320
	ldr	d0, [x8, #1600]
	adr	x8, #1240
	nop
	adrp	x9, #3723264
	add	x9, x9, #2368
	str	d0, [sp, #400]
	stp	x8, x9, [sp, #408]
	str	x22, [sp, #424]
	adrp	x8, #4079616
	ldr	x21, [x8, #1216]  // sel animateWithDuration:animations:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2232320
	ldr	d0, [x8, #1880]
	add	x2, sp, #392
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [sp, #424]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #344]
	bl	imp_objc_release
	ldr	x0, [sp, #352]
	bl	imp_objc_release
	ldr	x0, [sp, #312]
	bl	imp_objc_release
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	ldr	x0, [sp, #368]
	bl	imp_objc_release
	ldr	x0, [sp, #320]
	bl	imp_objc_release
	ldr	x0, [sp, #376]
	bl	imp_objc_release
	ldr	x0, [sp, #360]
	bl	imp_objc_release
	mov	x0, x19
L3f5ec:
	bl	imp_objc_release
L3f5f0:
	ldur	x8, [x29, #-120]
	adrp	x9, #3723264
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L3f62c
	add	sp, sp, #992
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L3f62c:
	bl	imp___stack_chk_fail

// @function 3f630   
sub_3f630:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #4100096
	ldr	x0, [x8, #2904]
	adrp	x8, #4079616
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x22, #4100096
	ldr	x0, [x22, #2632]
	adrp	x8, #4079616
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	mov	w8, #176
	adrp	x9, #3837952  // str "denied"
	add	x9, x9, #2912
	stp	x9, x8, [sp]
	adrp	x2, #3837952  // str "cld.betaGate.%@.%d"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, #2632]
	adrp	x8, #4075520
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L3f710
	adrp	x8, #4075520
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x19, eq
	b	L3f714
L3f710:
	mov	x0, #0
L3f714:
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 3f73c   
sub_3f73c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x1
	adrp	x8, #4100096
	ldr	x19, [x8, #2848]
	adrp	x8, #4079616
	ldr	x20, [x8, #48]  // sel buttonWithType:
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4079616
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x19
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4100096
	ldr	x0, [x8, #3112]
	adrp	x8, #3723264
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #4079616
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #17.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x23, #4100096
	ldr	x0, [x23, #2696]
	adrp	x8, #4079616
	ldr	x22, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #2232320
	ldr	d0, [x8, #2992]
	nop
	ldr	d1, [x8, #3000]
	nop
	ldr	d2, [x8, #3008]
	fmov	d3, #1.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	tbz	w21, #0, L3f8a8
	adrp	x8, #4075520
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2696]
	adrp	x8, #2232320
	ldr	d0, [x8, #2960]
	nop
	ldr	d1, [x8, #1640]
	nop
	ldr	d2, [x8, #1792]
	fmov	d3, #1.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	b	L3f8fc
L3f8a8:
	ldr	x0, [x23, #2696]
	adrp	x8, #4079616
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2232320
	ldr	d1, [x8, #1912]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2696]
	adrp	x8, #4079616
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
L3f8fc:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x19
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4075520
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #26.00000000
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3723264
	ldr	x8, [x8, #840]
	ldr	x22, [x8]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4075520
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4632515166703976448
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #1184]  // sel setActive:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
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
	b	imp_objc_autoreleaseReturnValue

// @function 3fa18   
sub_3fa18:
	ldr	x0, [x0, #32]
	adrp	x8, #4079616
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	b	imp_objc_msgSend

// @function 3fa2c   
sub_3fa2c:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #4136960
	ldrb	w9, [x8, #3752]
	tbz	w9, #0, L3fa68
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret
L3fa68:
	mov	w9, #1
	strb	w9, [x8, #3752]
	bl	sub_3df60
	cbz	w0, L3fa7c
	bl	sub_3e4cc
L3fa7c:
	bl	sub_3fb98
	bl	sub_3e218
	adrp	x24, #4100096
	ldr	x0, [x24, #2616]
	adrp	x8, #4075520
	ldr	x19, [x8, #2888]  // sel defaultCenter
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x25, #4100096
	ldr	x0, [x25, #2984]
	adrp	x8, #4079616
	ldr	x21, [x8, #848]  // sel mainQueue
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4075520
	ldr	x23, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x2, #3837952  // str "CLDVerifyChanged"
	add	x2, x2, #2848
	adrp	x5, #3788800
	add	x5, x5, #696
	mov	x0, x20
	mov	x1, x23
	mov	x3, #0
	mov	x4, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, #2616]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3723264
	ldr	x8, [x8, #384]
	ldr	x20, [x8]
	ldr	x0, [x25, #2984]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x5, #3788800
	add	x5, x5, #728
	mov	x0, x19
	mov	x1, x23
	mov	x2, x20
	mov	x3, #0
	mov	x4, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 3fb98   
sub_3fb98:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4100096
	ldr	x19, [x8, #3408]
	nop
	ldr	x0, [x8, #2792]
	adrp	x8, #4075520
	ldr	x1, [x8, #3944]  // sel URLWithString:
	adrp	x2, #3837952  // str "https://skytok.site/versions/status.json"
	add	x2, x2, #2336
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4083712
	ldr	x1, [x8, #336]  // sel requestWithURL:cachePolicy:timeoutInterval:
	fmov	d0, #15.00000000
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4100096
	ldr	x0, [x8, #2800]
	adrp	x8, #4075520
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	adrp	x3, #3788800
	add	x3, x3, #904
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 3fc7c   
sub_3fc7c:
	b	sub_3e218

// @function 3fc80   
sub_3fc80:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4100096
	ldr	x0, [x8, #2904]
	adrp	x8, #4079616
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4083712
	ldr	x1, [x8, #456]  // sel doubleForKey:
	adrp	x2, #3837952  // str "cld.versionGate.lastCheck"
	add	x2, x2, #2400
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4100096
	ldr	x0, [x8, #2872]
	adrp	x8, #4079616
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	fsub	d8, d0, d8
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2232320
	ldr	d0, [x8, #3024]
	fcmp	d8, d0
	b.le	L3fd2c
	bl	sub_3fb98
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	sub_3e218
L3fd2c:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 3fd3c   
sub_3fd3c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	x0, #0
	mov	x1, #48128
	movk	x1, #26016, lsl #16
	movk	x1, #1, lsl #32
	bl	imp_dispatch_time
	adrp	x1, #3723264
	ldr	x1, [x1, #808]
	adrp	x2, #3788800
	add	x2, x2, #760
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_after

// @function 3fd70   
sub_3fd70:
	b	sub_3fa2c

// @function 3fd74   
sub_3fd74:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x2
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4100096
	ldr	x0, [x8, #2808]
	adrp	x8, #4075520
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4075520
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L3fe30
	adrp	x8, #4075520
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, #0
	cbz	x19, L3fe34
	cmp	x0, #200
	b.ne	L3fe34
	adrp	x8, #4100096
	ldr	x0, [x8, #2960]
	adrp	x8, #4083712
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L3fe34
L3fe30:
	mov	x21, #0
L3fe34:
	adrp	x26, #4100096
	ldr	x0, [x26, #2592]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x8, x0
	mov	x0, x21
	tbnz	w8, #0, L3fef4
	adrp	x8, #4100096
	ldr	x0, [x8, #2584]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L3fef0
	adrp	x8, #4079616
	ldr	x25, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3837952  // str "releases"
	add	x2, x2, #2976
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x26, #2592]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L3ff00
	adrp	x2, #3837952  // str "releases"
	add	x2, x2, #2976
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L3ff04
L3fef0:
	mov	x0, #0
L3fef4:
	bl	imp_objc_retain
	mov	x22, x0
	b	L3ff0c
L3ff00:
	mov	x22, #0
L3ff04:
	mov	x0, x24
	bl	imp_objc_release
L3ff0c:
	adrp	x8, #3723264
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2232320
	ldr	d0, [x8, #1600]
	adr	x8, #124
	nop
	str	d0, [sp, #16]
	adrp	x9, #3723264
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	str	x22, [sp, #40]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x0, #3723264
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret

// @function 3ff9c   
sub_3ff9c:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	x19, x0
	adrp	x8, #3723264
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #4100096
	ldr	x0, [x8, #2904]
	adrp	x8, #4079616
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, #32]
	cbz	x0, L401b8
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	bl	imp_objc_retain
	adrp	x8, #4071424
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #128
	str	x0, [sp, #56]
	str	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L40234
	str	x21, [sp, #24]
	ldr	x8, [sp, #80]
	adrp	x9, #4071424
	adrp	x10, #4071424
	adrp	x11, #4075520
	adrp	x12, #4071424
	ldr	x23, [x8]
	adrp	x8, #4071424
	adrp	x13, #4071424
	adrp	x19, #4096000
L40054:
	mov	x20, #0
	ldr	x25, [x9, #2928]
	ldr	x26, [x10, #2936]
	ldr	x27, [x11, #456]
	ldr	x28, [x12, #2824]
	ldr	x9, [x8, #2832]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
	ldr	x8, [x13, #3512]
	stp	x8, x9, [sp, #40]
L4007c:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L40094
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
L40094:
	ldr	x8, [sp, #72]
	ldr	x22, [x8, x20, lsl #3]
	ldr	x0, [x19, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L40170
	mov	x0, x22
	mov	x1, x27
	adrp	x2, #3833856  // str "mod_build"
	add	x2, x2, #1600
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	mov	x1, x27
	adrp	x2, #3833856  // str "mod_version"
	add	x2, x2, #3040
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	ldr	x1, [sp, #48]
	mov	x2, x28
	bl	imp_objc_msgSend
	cbz	w0, L40124
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cmp	x0, #176
	b.eq	L40218
L40124:
	adrp	x8, #4096000
	ldr	x0, [x8, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L40160
	mov	x0, x22
	ldr	x1, [sp, #40]
	adrp	x2, #3813376  // str "2.1.67"
	add	x2, x2, #4064
	bl	imp_objc_msgSend
	cbnz	w0, L40218
L40160:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L40170:
	add	x20, x20, #1
	cmp	x21, x20
	b.ne	L4007c
	add	x2, sp, #64
	add	x3, sp, #128
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #4071424
	adrp	x10, #4071424
	adrp	x11, #4075520
	adrp	x12, #4071424
	adrp	x8, #4071424
	adrp	x13, #4071424
	cbnz	x0, L40054
	mov	w19, #0
	b	L4022c
L401b8:
	adrp	x8, #4096000
	ldr	x0, [x8, #2632]
	adrp	x8, #4075520
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	mov	w8, #176
	adrp	x9, #3833856  // str "beta"
	add	x9, x9, #3008
	stp	x9, x8, [sp]
	adrp	x2, #3833856  // str "cld.betaGate.%@.%d"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4071424
	ldr	x1, [x8, #2784]  // sel boolForKey:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbnz	w20, L402b4
	b	L402b8
L40218:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	w19, #1
L4022c:
	ldr	x21, [sp, #24]
	b	L40238
L40234:
	mov	w19, #0
L40238:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	eor	w19, w19, #0x1
	adrp	x8, #4096000
	ldr	x0, [x8, #2632]
	adrp	x8, #4075520
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	mov	w8, #176
	adrp	x9, #3833856  // str "beta"
	add	x9, x9, #3008
	stp	x9, x8, [sp]
	adrp	x2, #3833856  // str "cld.betaGate.%@.%d"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4071424
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	mov	x0, x21
	mov	x2, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w19, #0, L402b4
	bl	sub_3e0f4
	cbz	w0, L402b8
	mov	x0, #0
	bl	sub_40714
	b	L402b8
L402b4:
	bl	sub_402fc
L402b8:
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3719168
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L402f8
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
L402f8:
	bl	imp___stack_chk_fail
