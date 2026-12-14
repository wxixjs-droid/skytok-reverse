// @function d00cc   
sub_d00cc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #3506176
	ldr	x19, [x8, #2928]
	adrp	x8, #3481600
	ldr	x20, [x8, #2720]  // sel shared
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x1, #3284992  // str "senderUid"
	add	x1, x1, #3712
	mov	x0, x21
	bl	sub_d0438
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3485696
	ldr	x21, [x8, #936]  // sel stringValue
	adrp	x8, #3481600
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, Ld0188
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Ld01bc
Ld0188:
	adrp	x8, #3506176
	ldr	x0, [x8, #2632]
	adrp	x8, #3481600
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x20, xzr, ne
	bl	imp_objc_retain
Ld01bc:
	mov	x21, x0
	adrp	x8, #3481600
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, Ld0204
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, Ld0204
	adrp	x8, #3481600
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	eor	w22, w0, #0x1
	b	Ld0208
Ld0204:
	mov	w22, #0
Ld0208:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function d0234   
sub_d0234:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, Ld0418
	adrp	x8, #3526656
	ldr	x20, [x8, #2232]
	adrp	x8, #3506176
	ldr	x0, [x8, #2576]
	adrp	x8, #3481600
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	sub_d0820
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Ld0410
	adrp	x8, #3506176
	ldr	x0, [x8, #2968]
	adrp	x8, #3485696
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	tbz	w0, #0, Ld03c0
	bl	sub_d0944
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld03b8
	adrp	x8, #3481600
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x23, #3481600
	ldr	x1, [x23, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x0, #1501
	b.lo	Ld0350
	adrp	x8, #3485696
	ldr	x22, [x8, #1032]  // sel removeObjectAtIndex:
	ldr	x23, [x23, #3520]
Ld032c:
	mov	x0, x21
	mov	x1, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #1500
	b.hi	Ld032c
Ld0350:
	adrp	x8, #3506176
	ldr	x0, [x8, #2568]
	adrp	x8, #3481600
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #3920]  // sel array
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #3284992  // str "deleted.kept"
	add	x3, x3, #3232
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
Ld03b8:
	mov	x0, x21
	b	Ld040c
Ld03c0:
	adrp	x8, #3129344
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1638400
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #1380
	nop
	adrp	x9, #3129344
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x0, #3129344
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
Ld040c:
	bl	imp_objc_release
Ld0410:
	mov	x0, x20
	bl	imp_objc_release
Ld0418:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function d0438   
sub_d0438:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x1
	adrp	x8, #3129344
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, Ld04f4
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, Ld06c0
	adrp	x8, #3506176
	ldr	x0, [x8, #2584]
	adrp	x8, #3481600
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, Ld04fc
	adrp	x8, #3481600
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	b	Ld075c
Ld04f4:
	mov	x23, #0
	b	Ld0774
Ld04fc:
	mov	x0, x22
	bl	imp_NSSelectorFromString
	mov	x24, x0
	mov	x0, x21
	bl	imp_object_getClass
	mov	x23, x0
	bl	imp_class_isMetaClass
	cbz	w0, Ld052c
	mov	x0, x21
	mov	x1, x24
	bl	imp_class_getClassMethod
	b	Ld0538
Ld052c:
	mov	x0, x23
	mov	x1, x24
	bl	imp_class_getInstanceMethod
Ld0538:
	mov	x25, x0
	cbz	x0, Ld05a0
	mov	x0, x25
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	Ld06c0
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
Ld057c:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	Ld06cc
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	Ld06c8
	add	x8, x8, #1
	b	Ld057c
Ld05a0:
	mov	x0, x23
	bl	imp_class_isMetaClass
	tbnz	w0, #0, Ld06c0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #3481600
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3227648  // str "_"
	add	x0, x0, #416
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stp	x0, x22, [sp, #80]
	adrp	x8, #3506176
	ldr	x0, [x8, #2592]
	adrp	x8, #3481600
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3481600
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #96
	stp	x1, x24, [sp]
	mov	x0, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ld06b8
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, #3485696
Ld0640:
	mov	x25, #0
	ldr	x26, [x8, #360]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
Ld0650:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	Ld0668
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
Ld0668:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x25, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x23
	bl	imp_class_getInstanceVariable
	mov	x27, x0
	cbnz	x0, Ld06e4
	add	x25, x25, #1
	cmp	x24, x25
	b.ne	Ld0650
	add	x2, sp, #16
	add	x3, sp, #96
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #3485696
	cbnz	x0, Ld0640
Ld06b8:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
Ld06c0:
	mov	x23, #0
	b	Ld0764
Ld06c8:
	cbz	x12, Ld06d4
Ld06cc:
	cmp	w11, #35
	b.ne	Ld0718
Ld06d4:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	b	Ld0758
Ld06e4:
	mov	x0, x27
	bl	imp_ivar_getTypeEncoding
	cbz	x0, Ld07c0
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	Ld07c0
	mov	x0, x21
	mov	x1, x27
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	Ld07c4
Ld0718:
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
	b.eq	Ld06c0
	adrp	x8, #3485696
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
Ld0758:
	mov	x29, x29
Ld075c:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Ld0764:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
Ld0774:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3129344
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ld07d0
	mov	x0, x23
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
Ld07c0:
	mov	x23, #0
Ld07c4:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	b	Ld0764
Ld07d0:
	bl	imp___stack_chk_fail
	b	Ld07fc
	b	Ld07fc
	b	Ld07fc
	b	Ld07fc
	b	Ld07fc
	b	Ld07fc
	b	Ld07fc
	b	Ld07fc
	b	Ld07fc
	b	Ld07fc
Ld07fc:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	Ld0818
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Ld06c0
Ld0818:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function d0820   
sub_d0820:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x1, #3284992  // str "serverMessageID"
	add	x1, x1, #3744
	bl	sub_d0438
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3493888
	ldr	x21, [x8, #4032]  // sel longLongValue
	adrp	x8, #3481600
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, Ld08a0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	Ld08a0
	adrp	x8, #3485696
	ldr	x1, [x8, #1904]  // sel description
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	Ld0918
Ld08a0:
	adrp	x1, #3284992  // str "messageID"
	add	x1, x1, #3776
	mov	x0, x19
	bl	sub_d0438
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3506176
	ldr	x0, [x8, #2632]
	adrp	x8, #3481600
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, Ld0904
	adrp	x8, #3481600
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x21, eq
	b	Ld0908
Ld0904:
	mov	x0, #0
Ld0908:
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
Ld0918:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function d093c   
sub_d093c:
	ldr	x0, [x0, #32]
	b	sub_d0234

// @function d0944   
sub_d0944:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x21, #3547136
	ldr	x0, [x21, #136]
	cbnz	x0, Ld0a20
	adrp	x8, #3506176
	ldr	x0, [x8, #2568]
	adrp	x8, #3481600
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3284992  // str "deleted.kept"
	add	x2, x2, #3232
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3506176
	ldr	x19, [x8, #3936]
	nop
	ldr	x0, [x8, #2592]
	adrp	x8, #3481600
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3129344
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x2, x20, x8, ne
	adrp	x8, #3493888
	ldr	x1, [x8, #4040]  // sel orderedSetWithArray:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, #136]
	str	x0, [x21, #136]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, #136]
Ld0a20:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_retainAutoreleaseReturnValue

// @function d0a30   
sub_d0a30:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x3
	mov	x20, x2
	mov	x21, x1
	adrp	x8, #3129344
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	bl	imp_object_getClass
	mov	x1, x21
	bl	imp_class_getInstanceMethod
	stp	xzr, xzr, [sp, #8]
	cbz	x0, Ld0ae4
	add	x2, sp, #8
	mov	x1, x20
	mov	w3, #16
	bl	imp_method_getArgumentType
	mov	x20, #0
	ldrb	w8, [sp, #8]
	sub	w8, w8, #64
	cmp	w8, #49
	b.hi	Ld0b7c
	mov	w9, #1
	lsl	x9, x9, x8
	mov	x10, #1152939097061330944
	movk	x10, #2, lsl #16
	movk	x10, #2, lsl #48
	tst	x9, x10
	b.eq	Ld0aec
	adrp	x8, #3506176
	ldr	x0, [x8, #2632]
	adrp	x8, #3485696
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x19, [sp]
	adrp	x2, #3284992  // str "%lld"
	add	x2, x2, #3872
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Ld0b7c
Ld0ae4:
	mov	x20, #0
	b	Ld0b7c
Ld0aec:
	cbnz	x8, Ld0b7c
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3506176
	ldr	x0, [x8, #2632]
	adrp	x8, #3481600
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Ld0b34
	mov	x0, x19
	bl	imp_objc_retain
	b	Ld0b68
Ld0b34:
	adrp	x8, #3485696
	ldr	x20, [x8, #936]  // sel stringValue
	adrp	x8, #3481600
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, Ld0b70
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
Ld0b68:
	mov	x20, x0
	b	Ld0b74
Ld0b70:
	mov	x20, #0
Ld0b74:
	mov	x0, x19
	bl	imp_objc_release
Ld0b7c:
	ldr	x8, [sp, #24]
	adrp	x9, #3129344
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ld0bac
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue
Ld0bac:
	bl	imp___stack_chk_fail

// @function d0bb0   
sub_d0bb0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	bl	sub_d0944
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x2, [x20, #32]
	adrp	x8, #3481600
	ldr	x1, [x8, #3928]  // sel containsObject:
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld0cac
	ldr	x2, [x20, #32]
	adrp	x8, #3481600
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x21, #3481600
	ldr	x1, [x21, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #4001
	b.lo	Ld0c44
	adrp	x8, #3485696
	ldr	x20, [x8, #1032]  // sel removeObjectAtIndex:
	ldr	x21, [x21, #3520]
Ld0c20:
	mov	x0, x19
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #4000
	b.hi	Ld0c20
Ld0c44:
	adrp	x8, #3506176
	ldr	x0, [x8, #2568]
	adrp	x8, #3481600
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #3920]  // sel array
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #3284992  // str "deleted.kept"
	add	x3, x3, #3232
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
Ld0cac:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function d0cc0   
sub_d0cc0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3506176
	ldr	x0, [x8, #2568]
	adrp	x8, #3481600
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3223552  // str "feature.keepDeleted"
	add	x2, x2, #672
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, Ld0d70
	adrp	x1, #3284992  // str "message"
	add	x1, x1, #3904
	mov	x0, x19
	bl	sub_d0438
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x0, Ld0d78
	adrp	x8, #3526656
	ldr	x1, [x8, #2232]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, Ld0d80
	mov	w23, #1
	b	Ld0e60
Ld0d70:
	mov	w23, #0
	b	Ld0e70
Ld0d78:
	mov	w23, #0
	b	Ld0e60
Ld0d80:
	bl	sub_d0944
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, Ld0e3c
	mov	x0, x20
	bl	sub_d0820
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Ld0dd8
	adrp	x8, #3481600
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, Ld0dd8
	mov	w23, #1
	b	Ld0e50
Ld0dd8:
	adrp	x1, #3284992  // str "messageID"
	add	x1, x1, #3776
	mov	x0, x20
	bl	sub_d0438
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3506176
	ldr	x0, [x8, #2632]
	adrp	x8, #3481600
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	w0, Ld0e44
	adrp	x8, #3481600
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x23, x0
	b	Ld0e48
Ld0e3c:
	mov	w23, #0
	b	Ld0e58
Ld0e44:
	mov	w23, #0
Ld0e48:
	mov	x0, x24
	bl	imp_objc_release
Ld0e50:
	mov	x0, x22
	bl	imp_objc_release
Ld0e58:
	mov	x0, x21
	bl	imp_objc_release
Ld0e60:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
Ld0e70:
	adrp	x21, #3526656
	ldr	x1, [x21, #2240]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	w23, Ld0f18
	adrp	x8, #3485696
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1933312
	ldr	d1, [x8, #1936]
	fcmp	d0, d1
	b.le	Ld0ecc
	adrp	x8, #3485696
	ldr	x1, [x8, #32]  // sel setAlpha:
	adrp	x8, #1638400
	ldr	d0, [x8, #1616]
	mov	x0, x19
	bl	imp_objc_msgSend
Ld0ecc:
	cbnz	x20, Ld0f44
	ldr	x20, [x21, #2240]
	adrp	x8, #3506176
	ldr	x0, [x8, #2576]
	adrp	x8, #3481600
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
	b	Ld0f44
Ld0f18:
	cbz	x20, Ld0f44
	adrp	x8, #3485696
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x1, [x21, #2240]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Ld0f44:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function d0f5c   
sub_d0f5c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #3272704  // str "views"
	add	x0, x0, #928
	bl	sub_cfcb0
	cbz	w0, Ld10f4
	adrp	x8, #3493888
	ldr	x20, [x8, #4056]  // sel URL
	adrp	x8, #3481600
	ldr	x21, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, Ld10f4
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x24, #3506176
	ldr	x0, [x24, #2792]
	adrp	x8, #3481600
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, Ld10ec
	adrp	x8, #3485696
	ldr	x1, [x8, #2000]  // sel path
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #616]  // sel containsString:
	adrp	x2, #3284992  // str "/aweme/v1/aweme/stats"
	add	x2, x2, #0
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	tbz	w23, #0, Ld10ec
	adrp	x8, #3489792
	ldr	x1, [x8, #4064]  // sel absoluteString
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #496]  // sel stringByReplacingOccurrencesOfString:withString:
	adrp	x2, #3284992  // str "/aweme/v1/aweme/stats"
	add	x2, x2, #0
	adrp	x3, #3284992  // str "/aweme/v1/aweme/cld_ghost_stats"
	add	x3, x3, #32
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x24, #2792]
	adrp	x8, #3477504
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, Ld10dc
	adrp	x8, #3489792
	ldr	x24, [x8, #4072]  // sel setURL:
	mov	x0, x19
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, Ld10dc
	mov	x0, x19
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x0, #3284992  // str "video view hidden (stats request dropped)"
	add	x0, x0, #64
	bl	sub_cfdfc
Ld10dc:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
Ld10ec:
	mov	x0, x20
	bl	imp_objc_release
Ld10f4:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	b	Ld1118
	b	Ld1118
	b	Ld1118
Ld1118:
	cmp	w1, #1
	b.ne	Ld112c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Ld10f4
Ld112c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function d1e84   
sub_d1e84:
	sub	sp, sp, #176
	stp	d15, d14, [sp, #48]
	stp	d13, d12, [sp, #64]
	stp	d11, d10, [sp, #80]
	stp	d9, d8, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	stp	d4, d5, [sp, #32]
	mov	v12.16b, v3.16b
	mov	v13.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	adrp	x8, #3502080
	ldr	x0, [x8, #3200]
	adrp	x8, #3481600
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x20, #0
	fmov	d0, #0.50000000
	fmul	d12, d12, d0
	fmul	d13, d13, d0
	fcmp	d13, d12
	fcsel	d0, d13, d12, mi
	fcmp	d0, d12
	fcsel	d0, d12, d0, gt
	fsub	d14, d13, d0
	fsub	d15, d12, d0
	fmul	d6, d14, d14
	fmul	d1, d15, d15
	stp	d1, d6, [sp, #16]
	fmul	d0, d0, d0
	str	d0, [sp, #8]
	adrp	x8, #3481600
	ldr	x21, [x8, #2280]  // sel addLineToPoint:
	nop
	ldr	x22, [x8, #2240]
	adrp	x8, #1634304
	ldr	d8, [x8, #3392]
	mov	x23, #4575657221408423936
	adrp	x8, #1929216
	ldr	d9, [x8, #1944]
	adrp	x24, #1929216
	add	x24, x24, #1960
Ld1f48:
	scvtf	d0, w20
	fmul	d0, d0, d8
	fmov	d1, x23
	fmul	d0, d0, d1
	bl	imp___sincos_stret
	fabs	d3, d1
	fabs	d4, d0
	fmax	d2, d3, d9
	fdiv	d2, d13, d2
	fmax	d5, d4, d9
	fdiv	d5, d12, d5
	fcmp	d2, d5
	fcsel	d2, d2, d5, mi
	fmul	d5, d3, d2
	fmul	d6, d4, d2
	fcmp	d5, d14
	fccmp	d6, d15, #0, hi
	b.ls	Ld1fc8
	fmul	d2, d14, d3
	fmul	d3, d15, d4
	fadd	d2, d2, d3
	fmul	d3, d2, d2
	ldr	d4, [sp, #24]
	fsub	d3, d3, d4
	ldr	d4, [sp, #16]
	fsub	d3, d3, d4
	ldr	d4, [sp, #8]
	fadd	d3, d4, d3
	fmov	d4, xzr
	fmaxnm	d3, d3, d4
	fsqrt	d3, d3
	fadd	d2, d2, d3
Ld1fc8:
	ldr	s3, [x24, x20, lsl #2]
	fcvt	d3, s3
	ldr	d4, [sp, #32]
	fmul	d3, d3, d4
	fsub	d3, d3, d2
	ldr	d4, [sp, #40]
	fmul	d3, d3, d4
	fadd	d3, d2, d3
	fmul	d1, d1, d3
	fadd	d2, d11, d1
	fmul	d0, d0, d3
	fadd	d1, d10, d0
	cmp	x20, #0
	csel	x1, x22, x21, eq
	mov	x0, x19
	mov	v0.16b, v2.16b
	bl	imp_objc_msgSend
	add	x20, x20, #1
	cmp	x20, #128
	b.ne	Ld1f48
	adrp	x8, #3481600
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #3477504
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	bl	imp_CGPathCreateCopy
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	ldp	d13, d12, [sp, #64]
	ldp	d15, d14, [sp, #48]
	add	sp, sp, #176
	ret

// @function d207c   
sub_d207c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, Ld20b8
	ldrb	w8, [x19, #120]
	cbnz	w8, Ld20b8
	adrp	x8, #3485696
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	adrp	x2, #3215360  // str ""
	add	x2, x2, #2368
	mov	x0, x19
	bl	imp_objc_msgSend
Ld20b8:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function d20c8   
sub_d20c8:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x8, [x0, #32]
	ldr	x0, [x8, #8]
	adrp	x8, #3477504
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	ldr	x0, [x8, #8]
	adrp	x8, #3121152
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3473408
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function d2f74   
sub_d2f74:
	ldr	x8, [x0, #32]
	ldr	x0, [x8, #48]
	adrp	x8, #3477504
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	b	imp_objc_msgSend

// @function d2f8c   
sub_d2f8c:
	ldr	x8, [x0, #32]
	ldr	x0, [x8, #56]
	adrp	x8, #3477504
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	b	imp_objc_msgSend

// @function d2fa4   
sub_d2fa4:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #3497984
	adrp	x9, #3121152
	ldr	x9, [x9, #768]
	ldr	x8, [x8, #2744]
	str	x9, [sp, #40]
	adrp	x10, #1630208
	ldr	d0, [x10, #1600]
	adr	x10, #108
	nop
	str	d0, [sp, #48]
	adrp	x11, #3121152
	add	x11, x11, #2368
	stp	x10, x11, [sp, #56]
	ldr	x10, [x0, #32]
	str	x10, [sp, #72]
	str	x9, [sp]
	adr	x9, #192
	nop
	adrp	x11, #3121152
	add	x11, x11, #3584
	str	d0, [sp, #8]
	stp	x9, x11, [sp, #16]
	str	x10, [sp, #32]
	adrp	x9, #3473408
	ldr	x1, [x9, #1256]  // sel animateWithDuration:animations:completion:
	adrp	x9, #1626112
	ldr	d0, [x9, #1880]
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x8
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret

// @function d3038   
sub_d3038:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldr	x8, [x0, #32]
	ldr	x0, [x8, #8]
	adrp	x8, #3473408
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	adrp	x8, #1626112
	ldr	d0, [x8, #2008]
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x8, [x19, #32]
	ldr	x0, [x8, #8]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #3469312
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function d30b0   
sub_d30b0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3473408
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #3481600
	ldr	x1, [x8, #4088]  // sel setWindow:
	mov	x2, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function d3380   
sub_d3380:
	adrp	x8, #3534848
	ldrb	w8, [x8, #160]
	cbz	w8, Ld3390
	b	imp_CACurrentMediaTime
Ld3390:
	ret

// @function d3394   
sub_d3394:
	sub	sp, sp, #96
	stp	d9, d8, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v8.16b, v0.16b
	adrp	x8, #3534848
	ldr	x0, [x8, #248]
	adrp	x8, #3473408
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, Ld3468
	adrp	x8, #3117056
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1626112
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #2580
	nop
	adrp	x9, #3117056
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	fcmp	d8, #0.0
	b.ls	Ld344c
	adrp	x8, #3493888
	ldr	x0, [x8, #2744]
	adrp	x8, #3473408
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	add	x20, sp, #8
	fmov	d1, xzr
	add	x3, sp, #8
	mov	v0.16b, v8.16b
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	b	Ld3458
Ld344c:
	add	x20, sp, #8
	add	x0, sp, #8
	bl	sub_d3e08
Ld3458:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
Ld3468:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #96
	ret

// @function d34c4   
sub_d34c4:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3493888
	ldr	x0, [x8, #2600]
	adrp	x8, #3469312
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #3534848
	ldr	x8, [x9, #168]
	str	x0, [x9, #168]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function d387c   
sub_d387c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, Ld38a4
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
Ld38a4:
	adrp	x0, #2924544
	add	x0, x0, #3193
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3473408
	ldr	x20, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #204
	nop
	adrp	x3, #3534848
	add	x3, x3, #200
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #3469312
	ldr	x21, [x8, #3712]  // sel setTransform:
	adr	x2, #284
	nop
	adrp	x3, #3534848
	add	x3, x3, #208
	mov	x0, x19
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #3473408
	ldr	x22, [x8, #32]  // sel setAlpha:
	adr	x2, #552
	nop
	adrp	x3, #3534848
	add	x3, x3, #216
	mov	x0, x19
	mov	x1, x22
	bl	imp_MSHookMessageEx
	adrp	x0, #2924544
	add	x0, x0, #3220
	bl	imp_objc_getClass
	mov	x19, x0
	adr	x2, #668
	nop
	adrp	x3, #3534848
	add	x3, x3, #224
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adr	x2, #756
	nop
	adrp	x3, #3534848
	add	x3, x3, #232
	mov	x0, x19
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adr	x2, #1032
	nop
	adrp	x3, #3534848
	add	x3, x3, #240
	mov	x0, x19
	mov	x1, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_MSHookMessageEx

// @function d3988   
sub_d3988:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3534848
	ldr	x8, [x8, #200]
	blr	x8
	adrp	x8, #3473408
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Ld39ec
	mov	x0, x19
	bl	sub_d40f0
	adrp	x8, #3534848
	ldrb	w8, [x8, #160]
	cbz	w8, Ld39ec
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_d3f04
Ld39ec:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function d39f8   
sub_d39f8:
	sub	sp, sp, #160
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3534848
	ldrb	w8, [x8, #256]
	cmp	w8, #1
	b.ne	Ld3a58
	adrp	x8, #3534848
	ldr	x8, [x8, #208]
	ldp	q0, q1, [x21]
	ldr	q2, [x21, #32]
	stp	q1, q2, [sp, #64]
	str	q0, [sp, #48]
	add	x2, sp, #48
	mov	x0, x20
	mov	x1, x19
	blr	x8
	b	Ld3b10
Ld3a58:
	adrp	x8, #3514368
	ldr	x22, [x8, #2256]
	adrp	x8, #3493888
	ldr	x0, [x8, #3360]
	adrp	x8, #3485696
	ldr	x1, [x8, #56]  // sel valueWithCGAffineTransform:
	ldp	q0, q1, [x21]
	ldr	q2, [x21, #32]
	stp	q1, q2, [sp, #64]
	str	q0, [sp, #48]
	add	x2, sp, #48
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
	adrp	x8, #3534848
	ldr	x22, [x8, #208]
	nop
	ldrb	w8, [x8, #160]
	cbz	w8, Ld3af0
	adrp	x8, #3534848
	add	x8, x8, #184
	ldp	d0, d1, [x8]
	ldp	q2, q3, [x21]
	ldr	q4, [x21, #32]
	stp	q3, q4, [sp, #64]
	str	q2, [sp, #48]
	mov	x8, sp
	add	x0, sp, #48
	bl	imp_CGAffineTransformTranslate
	b	Ld3b00
Ld3af0:
	ldp	q0, q1, [x21]
	ldr	q2, [x21, #32]
	stp	q1, q2, [sp, #16]
	str	q0, [sp]
Ld3b00:
	mov	x2, sp
	mov	x0, x20
	mov	x1, x19
	blr	x22
Ld3b10:
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	add	sp, sp, #160
	ret

// @function d3b28   
sub_d3b28:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3534848
	ldrb	w8, [x8, #256]
	cmp	w8, #1
	b.eq	Ld3ba0
	adrp	x8, #3514368
	ldr	x21, [x8, #2248]
	adrp	x8, #3493888
	ldr	x0, [x8, #2576]
	adrp	x8, #3469312
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v8.16b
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
Ld3ba0:
	adrp	x8, #3534848
	ldr	x2, [x8, #216]
	mov	x0, x20
	mov	x1, x19
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	br	x2

// @function d3bc8   
sub_d3bc8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3534848
	ldr	x8, [x8, #224]
	blr	x8
	adrp	x8, #3473408
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Ld3c2c
	mov	x0, x19
	bl	sub_d40f0
	adrp	x8, #3534848
	ldrb	w8, [x8, #160]
	cbz	w8, Ld3c2c
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_d3f04
Ld3c2c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function d3c38   
sub_d3c38:
	sub	sp, sp, #160
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3534848
	ldrb	w8, [x8, #256]
	cmp	w8, #1
	b.ne	Ld3c98
	adrp	x8, #3534848
	ldr	x8, [x8, #232]
	ldp	q0, q1, [x21]
	ldr	q2, [x21, #32]
	stp	q1, q2, [sp, #64]
	str	q0, [sp, #48]
	add	x2, sp, #48
	mov	x0, x20
	mov	x1, x19
	blr	x8
	b	Ld3d50
Ld3c98:
	adrp	x8, #3514368
	ldr	x22, [x8, #2256]
	adrp	x8, #3493888
	ldr	x0, [x8, #3360]
	adrp	x8, #3485696
	ldr	x1, [x8, #56]  // sel valueWithCGAffineTransform:
	ldp	q0, q1, [x21]
	ldr	q2, [x21, #32]
	stp	q1, q2, [sp, #64]
	str	q0, [sp, #48]
	add	x2, sp, #48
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
	adrp	x8, #3534848
	ldr	x22, [x8, #232]
	nop
	ldrb	w8, [x8, #160]
	cbz	w8, Ld3d30
	adrp	x8, #3534848
	add	x8, x8, #184
	ldp	d0, d1, [x8]
	ldp	q2, q3, [x21]
	ldr	q4, [x21, #32]
	stp	q3, q4, [sp, #64]
	str	q2, [sp, #48]
	mov	x8, sp
	add	x0, sp, #48
	bl	imp_CGAffineTransformTranslate
	b	Ld3d40
Ld3d30:
	ldp	q0, q1, [x21]
	ldr	q2, [x21, #32]
	stp	q1, q2, [sp, #16]
	str	q0, [sp]
Ld3d40:
	mov	x2, sp
	mov	x0, x20
	mov	x1, x19
	blr	x22
Ld3d50:
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	add	sp, sp, #160
	ret

// @function d3d68   
sub_d3d68:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3534848
	ldrb	w8, [x8, #256]
	cmp	w8, #1
	b.eq	Ld3de0
	adrp	x8, #3514368
	ldr	x21, [x8, #2248]
	adrp	x8, #3493888
	ldr	x0, [x8, #2576]
	adrp	x8, #3469312
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v8.16b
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
Ld3de0:
	adrp	x8, #3534848
	ldr	x2, [x8, #240]
	mov	x0, x20
	mov	x1, x19
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	br	x2

// @function d3e08   
sub_d3e08:
	sub	sp, sp, #272
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	adrp	x8, #3117056
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3469312
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ld3ec8
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x22, [x8]
Ld3e74:
	mov	x23, #0
Ld3e78:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	Ld3e90
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Ld3e90:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x23, lsl #3]
	bl	sub_d3f04
	add	x23, x23, #1
	cmp	x23, x21
	b.lo	Ld3e78
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, Ld3e74
Ld3ec8:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-56]
	adrp	x9, #3117056
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ld3f00
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	add	sp, sp, #272
	ret
Ld3f00:
	bl	imp___stack_chk_fail

// @function d3f04   
sub_d3f04:
	sub	sp, sp, #256
	stp	d9, d8, [sp, #192]
	stp	x22, x21, [sp, #208]
	stp	x20, x19, [sp, #224]
	stp	x29, x30, [sp, #240]
	add	x29, sp, #240
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x21, #3534848
	mov	w8, #1
	strb	w8, [x21, #256]
	adrp	x8, #3514368
	ldr	x1, [x8, #2256]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Ld3f64
	adrp	x8, #3485696
	ldr	x1, [x8, #48]  // sel CGAffineTransformValue
	sub	x8, x29, #96
	mov	x0, x20
	bl	imp_objc_msgSend
	b	Ld3f7c
Ld3f64:
	adrp	x8, #3117056
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [x29, #-96]
	ldr	q0, [x8, #32]
	stur	q0, [x29, #-64]
Ld3f7c:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3534848
	ldrb	w8, [x8, #160]
	cbz	w8, Ld3fc0
	adrp	x8, #3534848
	add	x8, x8, #184
	ldp	d0, d1, [x8]
	ldp	q2, q3, [x29, #-96]
	stp	q2, q3, [sp, #48]
	ldur	q2, [x29, #-64]
	str	q2, [sp, #80]
	add	x20, sp, #96
	add	x8, sp, #96
	add	x0, sp, #48
	bl	imp_CGAffineTransformTranslate
	b	Ld3fd4
Ld3fc0:
	add	x20, sp, #96
	ldp	q0, q1, [x29, #-96]
	stp	q0, q1, [sp, #96]
	ldur	q0, [x29, #-64]
	str	q0, [sp, #128]
Ld3fd4:
	ldp	q0, q1, [x20]
	ldr	q2, [x20, #32]
	stp	q1, q2, [sp, #16]
	str	q0, [sp]
	adrp	x8, #3469312
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x1, [x8, #2248]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Ld4068
	mov	x20, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	bl	sub_d408c
	fabd	d8, d8, d0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1622016
	ldr	d0, [x8, #1696]
	fcmp	d8, d0
	b.le	Ld4068
	mov	x0, x19
	bl	sub_d408c
	adrp	x8, #3469312
	ldr	x1, [x8, #32]  // sel setAlpha:
	mov	x0, x19
	bl	imp_objc_msgSend
Ld4068:
	strb	wzr, [x21, #256]
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #240]
	ldp	x20, x19, [sp, #224]
	ldp	x22, x21, [sp, #208]
	ldp	d9, d8, [sp, #192]
	add	sp, sp, #256
	ret

// @function d408c   
sub_d408c:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #3510272
	ldr	x1, [x8, #2248]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, Ld40d0
	adrp	x8, #3469312
	ldr	x1, [x8, #648]  // sel doubleValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	b	Ld40d4
Ld40d0:
	fmov	d8, #1.00000000
Ld40d4:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function d40f0   
sub_d40f0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x20, #3530752
	ldr	x0, [x20, #248]
	cbnz	x0, Ld4140
	adrp	x8, #3489792
	ldr	x0, [x8, #3640]
	adrp	x8, #3473408
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #248]
	str	x0, [x20, #248]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #248]
Ld4140:
	adrp	x8, #3465216
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function d4160   
sub_d4160:
	b	sub_d4164

// @function d4164   
sub_d4164:
	sub	sp, sp, #368
	stp	d9, d8, [sp, #256]
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	adrp	x8, #3112960
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3530752
	ldrb	w8, [x8, #264]
	adrp	x19, #3514368
	add	x19, x19, #368
	ldr	x28, [x19]
	mov	x0, x19
	blr	x28
	ldrb	w9, [x0]
	cmp	w8, #0
	ccmp	w9, #0, #0, ne
	b.ne	Ld4310
	adrp	x27, #3489792
	ldr	x0, [x27, #3112]
	adrp	x8, #3465216
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3465216
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, Ld4310
	adrp	x8, #3469312
	ldr	x1, [x8, #1616]  // sel pointSize
	mov	x0, x21
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.ls	Ld4310
	mov	v8.16b, v0.16b
	adrp	x8, #1622016
	ldr	d0, [x8, #2344]
	fmul	d0, d8, d0
	fcvtas	x8, d0
	mov	x9, #7378697629483820646
	movk	x9, #26215
	smulh	x9, x8, x9
	asr	x10, x9, #2
	add	x9, x10, x9, lsr #63
	mov	w10, #10
	msub	x24, x9, x10, x8
	cmp	x24, #3
	b.ne	Ld4378
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3530752
	ldr	w8, [x8, #296]
	cmp	w8, #4
	b.eq	Ld4274
	cbnz	w8, Ld42c8
	mov	x0, x20
	bl	imp_objc_release
	b	Ld4310
Ld4274:
	adrp	x23, #3530752
	ldr	x8, [x23, #288]
	cbz	x8, Ld4370
	adrp	x8, #3481600
	ldr	x1, [x8, #128]  // sel familyName
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x23, #288]
	adrp	x8, #3465216
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbnz	w23, Ld4310
	b	Ld4378
Ld42c8:
	adrp	x8, #3477504
	ldr	x1, [x8, #2472]  // sel fontName
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3231744  // str "."
	add	x2, x2, #2752
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	tbz	w23, #0, Ld4378
Ld4310:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x24, x0
	mov	x21, x0
Ld4320:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_autorelease
	ldur	x8, [x29, #-112]
	adrp	x9, #3112960
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ld4ae4
	mov	x0, x24
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	ldp	d9, d8, [sp, #256]
	add	sp, sp, #368
	ret
Ld4370:
	mov	x0, x20
	bl	imp_objc_release
Ld4378:
	adrp	x8, #3530752
	ldr	x8, [x8, #448]
	cmn	x8, #1
	b.ne	Ld4ab4
Ld4388:
	adrp	x8, #3489792
	ldr	x20, [x8, #2632]
	adrp	x8, #3477504
	ldr	x23, [x8, #2472]  // sel fontName
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d8, [sp, #8]
	str	x0, [sp]
	adrp	x2, #3272704  // str "%@|%.3f"
	add	x2, x2, #352
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #536]  // sel rangeOfString:
	adrp	x2, #3272704  // str "VF"
	add	x2, x2, #384
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	str	x24, [sp, #40]
	b.ne	Ld4488
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #616]  // sel containsString:
	adrp	x2, #3272704  // str "variable"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbnz	w26, Ld4490
	b	Ld44cc
Ld4488:
	mov	x0, x22
	bl	imp_objc_release
Ld4490:
	mov	x0, x21
	bl	sub_d68e8
	adrp	x8, #3481600
	ldr	x1, [x8, #120]  // sel stringByAppendingFormat:
	str	d0, [sp]
	adrp	x2, #3272704  // str "|%.2f"
	add	x2, x2, #448
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x22
Ld44cc:
	adrp	x8, #3530752
	ldr	x0, [x8, #440]
	adrp	x8, #3465216
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Ld4504
	mov	x0, x22
	bl	imp_objc_retain
	mov	x24, x0
	b	Ld46f4
Ld4504:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3530752
	ldr	x8, [x8, #464]
	cmn	x8, #1
	b.ne	Ld4acc
Ld4520:
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3465216
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	x0, Ld45c0
	bl	sub_20edc8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, Ld45d4
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3465216
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	tbz	w26, #0, Ld45d4
	mov	x0, x25
	bl	imp_objc_release
Ld45c0:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	Ld46e4
Ld45d4:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	adrp	x8, #3530752
	ldr	x0, [x8, #456]
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #3465216
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ld4708
	stp	x21, x22, [sp, #16]
	ldr	x8, [sp, #64]
	ldr	x26, [x8]
	adrp	x8, #3469312
Ld4620:
	mov	x22, #0
	ldr	x27, [x8, #616]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
Ld4630:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	Ld4648
	mov	x0, x23
	bl	imp_objc_enumerationMutation
Ld4648:
	ldr	x8, [sp, #56]
	ldr	x2, [x8, x22, lsl #3]
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld46bc
	add	x22, x22, #1
	cmp	x21, x22
	b.ne	Ld4630
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x23
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #3469312
	cbnz	x0, Ld4620
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x21, [sp, #16]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x27, #3489792
	ldr	x22, [sp, #24]
	b	Ld4728
Ld46bc:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x21, [sp, #16]
	mov	x0, x21
	bl	imp_objc_release
	ldr	x22, [sp, #24]
Ld46e4:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x24, x0
	mov	x21, x0
Ld46f4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	Ld4320
Ld4708:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
Ld4728:
	adrp	x26, #3530752
	mov	x0, x19
	blr	x28
	mov	w8, #1
	strb	w8, [x0]
	ldr	x8, [sp, #40]
	cmp	x8, #3
	b.eq	Ld47cc
	adrp	x8, #3510272
	ldr	d0, [x8, #2264]
	fmov	d1, #1.00000000
	fcmp	d0, d1
	b.eq	Ld47cc
	mov	x25, x22
	fmul	d0, d8, d0
	mov	x8, #4636737291354636288
	fmov	d1, x8
	fmul	d0, d0, d1
	frinta	d0, d0
	fdiv	d0, d0, d1
	adrp	x8, #1622016
	ldr	d1, [x8, #1952]
	fadd	d8, d0, d1
	adrp	x8, #3469312
	ldr	x1, [x8, #1880]  // sel fontWithSize:
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	csel	x0, x21, x0, eq
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x21, x24
	b	Ld47d0
Ld47cc:
	mov	x25, x22
Ld47d0:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x22, #3530752
	ldr	w8, [x22, #296]
	cbz	w8, Ld48c0
	mov	x0, x21
	bl	sub_d68e8
	mov	v9.16b, v0.16b
	ldr	w8, [x22, #296]
	cmp	w8, #1
	b.eq	Ld48d4
	cmp	w8, #4
	b.ne	Ld48e0
	adrp	x8, #3530752
	ldr	x2, [x8, #272]
	mov	x22, x25
	cbz	x2, Ld49d0
	ldr	x0, [x27, #3112]
	adrp	x8, #3481600
	ldr	x1, [x8, #72]  // sel fontWithName:size:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, Ld4a68
	adrp	x8, #3112960
	ldr	x8, [x8, #536]
	ldr	d0, [x8]
	fcmp	d9, d0
	b.lt	Ld4a68
	adrp	x8, #3469312
	ldr	x1, [x8, #1624]  // sel fontDescriptor
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3481600
	ldr	x1, [x8, #136]  // sel fontDescriptorWithSymbolicTraits:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	str	x24, [sp, #40]
	cbz	x24, Ld49d8
	ldr	x0, [x27, #3112]
	adrp	x8, #3473408
	ldr	x1, [x8, #544]  // sel fontWithDescriptor:size:
	mov	x2, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	Ld49dc
Ld48c0:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x24, x0
	mov	x22, x25
	b	Ld4a80
Ld48d4:
	adrp	x8, #3112960
	ldr	x8, [x8, #464]
	b	Ld48f8
Ld48e0:
	adrp	x9, #3112960
	ldr	x9, [x9, #472]
	adrp	x10, #3112960
	ldr	x10, [x10, #456]
	cmp	w8, #2
	csel	x8, x9, x10, eq
Ld48f8:
	ldr	x0, [x8]
	mov	x22, x25
	ldr	x23, [x27, #3112]
	adrp	x8, #3469312
	ldr	x24, [x8, #1632]  // sel systemFontOfSize:weight:
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x23
	mov	x1, x24
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #1624]  // sel fontDescriptor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3473408
	ldr	x1, [x8, #536]  // sel fontDescriptorWithDesign:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	x23, Ld49ac
	ldr	x0, [x27, #3112]
	adrp	x8, #3473408
	ldr	x1, [x8, #544]  // sel fontWithDescriptor:size:
	mov	x2, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	Ld49b0
Ld49ac:
	mov	x25, #0
Ld49b0:
	adrp	x26, #3530752
	cmp	x25, #0
	csel	x0, x21, x25, eq
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	b	Ld4a78
Ld49d0:
	mov	x23, #0
	b	Ld4a68
Ld49d8:
	mov	x25, #0
Ld49dc:
	adrp	x8, #3481600
	ldr	x26, [x8, #128]  // sel familyName
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3465216
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	cbz	w24, Ld4a54
	mov	x0, x25
	bl	imp_objc_retain
	mov	x0, x23
	bl	imp_objc_release
	mov	x23, x25
Ld4a54:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	adrp	x26, #3530752
Ld4a68:
	cmp	x23, #0
	csel	x0, x21, x23, eq
	bl	imp_objc_retain
	mov	x24, x0
Ld4a78:
	mov	x0, x23
	bl	imp_objc_release
Ld4a80:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	blr	x28
	strb	wzr, [x0]
	cbz	x24, Ld46f4
	ldr	x0, [x26, #440]
	adrp	x8, #3465216
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x24
	mov	x3, x20
	bl	imp_objc_msgSend
	b	Ld46f4
Ld4ab4:
	adrp	x0, #3530752
	add	x0, x0, #448
	adrp	x1, #3186688
	add	x1, x1, #816
	bl	imp_dispatch_once
	b	Ld4388
Ld4acc:
	adrp	x0, #3530752
	add	x0, x0, #464
	adrp	x1, #3186688
	add	x1, x1, #848
	bl	imp_dispatch_once
	b	Ld4520
Ld4ae4:
	bl	imp___stack_chk_fail

// @function d4ae8   
sub_d4ae8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #3530752
	ldrb	w8, [x8, #264]
	cbz	w8, Ld4b64
	adrp	x0, #3514368
	add	x0, x0, #368
	ldr	x8, [x0]
	blr	x8
	mov	x19, x0
	ldrb	w21, [x0]
	mov	w8, #1
	strb	w8, [x0]
	adrp	x8, #3489792
	ldr	x0, [x8, #3112]
	adrp	x8, #3469312
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	strb	w21, [x19]
	bl	sub_d4164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	b	Ld4b68
Ld4b64:
	mov	x19, #0
Ld4b68:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function d4b7c   
sub_d4b7c:
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	adrp	x8, #3489792
	ldr	x0, [x8, #2568]
	adrp	x8, #3465216
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3465216
	ldr	x20, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3272704  // str "font.nunitoDefault"
	add	x2, x2, #992
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld4dd4
	adrp	x8, #3489792
	ldr	x0, [x8, #2624]
	adrp	x8, #3465216
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3477504
	ldr	x1, [x8, #2208]  // sel pathForResource:ofType:
	adrp	x2, #3272704  // str "cld_nunito"
	add	x2, x2, #1024
	adrp	x3, #3264512  // str "ttf"
	add	x3, x3, #1984
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x21, Ld4dcc
	adrp	x8, #3465216
	ldr	x23, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3272704  // str "font.nunitoDefault"
	add	x3, x3, #992
	mov	x0, x19
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x0, #3215360  // str "fonts"
	add	x0, x0, #2592
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #2000]  // sel path
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3465216
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #3272704  // str "Nunito.ttf"
	add	x2, x2, #1056
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3489792
	ldr	x0, [x8, #2776]
	adrp	x8, #3465216
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #2008]  // sel fileExistsAtPath:
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld4d4c
	adrp	x8, #3481600
	ldr	x1, [x8, #144]  // sel stringByDeletingLastPathComponent
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3465216
	ldr	x1, [x8, #3872]  // sel createDirectoryAtPath:withIntermediateDirectories:attributes:error:
	mov	x0, x25
	mov	x2, x26
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3477504
	ldr	x1, [x8, #2224]  // sel copyItemAtPath:toPath:error:
	mov	x0, x25
	mov	x2, x21
	mov	x3, x24
	mov	x4, #0
	bl	imp_objc_msgSend
	cbz	w0, Ld4dbc
Ld4d4c:
	adrp	x8, #3465216
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x2, #3272704  // str "Nunito.ttf"
	add	x2, x2, #1056
	adrp	x3, #3207168  // str "font.custom"
	add	x3, x3, #3136
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3465216
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3207168  // str "font.family"
	add	x3, x3, #3104
	mov	x0, x19
	mov	w2, #4
	bl	imp_objc_msgSend
	adrp	x3, #3207168  // str "feature.globalFont"
	add	x3, x3, #3040
	mov	x0, x19
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3489792
	ldr	x0, [x8, #2560]
	adrp	x8, #3465216
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3272704  // str "Font: Nunito set as the app-wide font"
	add	x2, x2, #1088
	bl	imp_objc_msgSend
Ld4dbc:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
Ld4dcc:
	mov	x0, x21
	bl	imp_objc_release
Ld4dd4:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3465216
	ldr	x23, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3207168  // str "font.scalePct"
	add	x2, x2, #3072
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x2, #3207168  // str "font.family"
	add	x2, x2, #3104
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	w0, #4
	csel	w8, wzr, w0, hi
	cmp	w8, #4
	b.ne	Ld53cc
	adrp	x8, #3465216
	ldr	x27, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3207168  // str "font.custom"
	add	x2, x2, #3136
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #3489792
	ldr	x0, [x8, #2632]
	adrp	x8, #3465216
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3465216
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, Ld4efc
	adrp	x8, #3465216
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	x0, Ld4efc
	adrp	x25, #3530752
	ldr	x0, [x25, #432]
	cbnz	x0, Ld4ed0
	adrp	x8, #3489792
	ldr	x0, [x8, #2912]
	adrp	x8, #3469312
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x25, #432]
	str	x0, [x25, #432]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x25, #432]
Ld4ed0:
	adrp	x8, #3469312
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Ld4f04
	bl	imp_objc_retain
	mov	x28, x0
	mov	x25, x0
	b	Ld5328
Ld4efc:
	mov	x25, #0
	b	Ld5330
Ld4f04:
	str	x23, [sp, #48]
	str	x27, [sp, #64]
	adrp	x0, #3215360  // str "fonts"
	add	x0, x0, #2592
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #2000]  // sel path
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #416]  // sel lastPathComponent
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3465216
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	mov	x0, x28
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3489792
	ldr	x0, [x8, #2792]
	adrp	x8, #3477504
	ldr	x1, [x8, #2184]  // sel fileURLWithPath:
	str	x25, [sp, #56]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	bl	imp_CTFontManagerCreateFontDescriptorsFromURL
	mov	x27, x0
	adrp	x8, #3465216
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	str	x27, [sp, #72]
	cbz	x0, Ld50c0
	adrp	x8, #3465216
	ldr	x25, [x8, #3560]  // sel firstObject
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3112960
	ldr	x8, [x8, #1128]
	ldr	x1, [x8]
	bl	imp_CTFontDescriptorCopyAttribute
	mov	x28, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x28, Ld50c0
	mov	x0, x27
	str	x25, [sp, #32]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3108864
	ldr	x8, [x8, #1112]
	ldr	x1, [x8]
	bl	imp_CTFontDescriptorCopyAttribute
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3485696
	ldr	x0, [x8, #2736]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	str	x25, [sp, #40]
	cbz	w0, Ld50f0
	adrp	x8, #3473408
	ldr	x27, [x8, #2280]  // sel characterIsMember:
	mov	x0, x25
	mov	x1, x27
	mov	w2, #1072
	bl	imp_objc_msgSend
	adrp	x23, #3268608  // str "NO \u2014 Russian text falls back to the system font"
	add	x23, x23, #1216
	cbz	w0, Ld5100
	mov	x0, x25
	mov	x1, x27
	mov	w2, #1103
	bl	imp_objc_msgSend
	adrp	x8, #3268608  // str "yes"
	add	x8, x8, #1184
	mov	x25, x0
	cmp	w0, #0
	csel	x23, x8, x23, ne
	b	Ld5104
Ld50c0:
	adrp	x8, #3485696
	ldr	x0, [x8, #2560]
	adrp	x8, #3461120
	ldr	x1, [x8, #2712]  // sel log:
	str	x24, [sp]
	adrp	x2, #3268608  // str "Font: can't read %@"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x28, #0
	mov	x25, #0
	ldr	x27, [sp, #64]
	b	Ld530c
Ld50f0:
	mov	w25, #0
	adrp	x23, #3268608  // str "NO \u2014 Russian text falls back to the system font"
	add	x23, x23, #1216
	b	Ld5104
Ld5100:
	mov	w25, #0
Ld5104:
	adrp	x8, #3485696
	ldr	x0, [x8, #2560]
	adrp	x8, #3461120
	ldr	x1, [x8, #2712]  // sel log:
	stp	x28, x23, [sp]
	adrp	x2, #3268608  // str "Font: %@ has Cyrillic: %@"
	add	x2, x2, #1152
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #3485696
	ldr	x0, [x8, #2568]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #3231744  // str "font.customCyrillic"
	add	x2, x2, #224
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x23
	bl	imp_objc_release
	cmp	w25, w27
	ldr	x23, [sp, #32]
	b.eq	Ld51a8
	adrp	x8, #3485696
	ldr	x0, [x8, #2568]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3461120
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3231744  // str "font.customCyrillic"
	add	x3, x3, #224
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
Ld51a8:
	str	xzr, [sp, #88]
	add	x2, sp, #88
	ldr	x0, [sp, #80]
	mov	w1, #1
	bl	imp_CTFontManagerRegisterFontsForURL
	ldr	x27, [sp, #64]
	tbnz	w0, #0, Ld51e8
	ldr	x22, [sp, #88]
	adrp	x8, #3465216
	ldr	x1, [x8, #1952]  // sel code
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	x0, #105
	b.ne	Ld52d8
	mov	x0, x22
	bl	imp_objc_release
Ld51e8:
	adrp	x8, #3526656
	ldr	x0, [x8, #432]
	adrp	x8, #3465216
	ldr	x25, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x1, x25
	mov	x2, x28
	mov	x3, x24
	bl	imp_objc_msgSend
	ldr	x0, [sp, #72]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3108864
	ldr	x8, [x8, #1120]
	ldr	x1, [x8]
	bl	imp_CTFontDescriptorCopyAttribute
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x23, #3526656
	ldr	x8, [x23, #280]
	cbnz	x8, Ld5274
	adrp	x8, #3485696
	ldr	x0, [x8, #2912]
	adrp	x8, #3465216
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, #280]
	str	x0, [x23, #280]
	mov	x0, x8
	bl	imp_objc_release
Ld5274:
	adrp	x8, #3485696
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, Ld52ac
	ldr	x0, [x23, #280]
	mov	x1, x25
	mov	x2, x22
	mov	x3, x24
	bl	imp_objc_msgSend
Ld52ac:
	adrp	x8, #3485696
	ldr	x0, [x8, #2560]
	stp	x28, x24, [sp]
	adrp	x2, #3268608  // str "Font: imported %@ (%@)"
	add	x2, x2, #1280
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_retain
	mov	x25, x0
	b	Ld52f8
Ld52d8:
	adrp	x8, #3485696
	ldr	x0, [x8, #2560]
	stp	x24, x22, [sp]
	adrp	x2, #3268608  // str "Font: register %@ failed: %@"
	add	x2, x2, #1248
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x25, #0
Ld52f8:
	ldr	x23, [sp, #40]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
Ld530c:
	ldr	x22, [sp, #56]
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
Ld5328:
	mov	x0, x28
	bl	imp_objc_release
Ld5330:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x26, #3526656
	str	x25, [x26, #272]
	mov	x0, x24
	bl	imp_objc_release
	ldr	x8, [x26, #272]
	cbz	x8, Ld53c4
	adrp	x8, #3526656
	ldr	x22, [x8, #280]
	adrp	x2, #3203072  // str "font.custom"
	add	x2, x2, #3136
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3465216
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3526656
	str	x0, [x8, #288]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x8, [x26, #272]
	cmp	x8, #0
	cset	w8, ne
	lsl	w8, w8, #2
	b	Ld53cc
Ld53c4:
	adrp	x9, #3526656
	str	xzr, [x9, #288]
Ld53cc:
	sub	x9, x21, #50
	cmp	x9, #150
	mov	w9, #100
	csel	x9, x9, x21, hi
	scvtf	d0, x9
	mov	x9, #4636737291354636288
	fmov	d1, x9
	fdiv	d0, d0, d1
	adrp	x9, #3506176
	str	d0, [x9, #2264]
	adrp	x9, #3526656
	str	w8, [x9, #296]
	adrp	x2, #3203072  // str "feature.globalFont"
	add	x2, x2, #3040
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3526656
	strb	w0, [x8, #264]
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	add	sp, sp, #192
	ret

// @function d5440   
sub_d5440:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	adrp	x8, #3108864
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	bl	sub_d4b7c
	adrp	x8, #3485696
	ldr	x0, [x8, #3112]
	adrp	x8, #3461120
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	bl	imp_object_getClass
	str	wzr, [sp, #44]
	add	x1, sp, #44
	bl	imp_class_copyMethodList
	mov	x19, x0
	ldr	w8, [sp, #44]
	cbz	w8, Ld577c
	mov	x26, #0
	stp	x19, xzr, [sp, #24]
	adrp	x8, #3465216
	ldr	x20, [x8, #520]  // sel hasPrefix:
	nop
	adrp	x22, #3268608  // str "tux_"
	add	x22, x22, #1312
	ldr	x24, [x8, #616]
	adrp	x27, #3268608  // str "Attributes"
	add	x27, x27, #1440
	adrp	x28, #3268608  // str "configurationFrom"
	add	x28, x28, #1472
	mov	w23, #1
	mov	x21, #275
	movk	x21, #19, lsl #32
	str	x24, [sp, #16]
Ld54e4:
	ldr	x0, [x19, x26, lsl #3]
	bl	imp_method_getName
	bl	imp_NSStringFromSelector
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld5554
	mov	x0, x25
	mov	x1, x20
	adrp	x2, #3268608  // str "_tux_"
	add	x2, x2, #1344
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld5554
	mov	x0, x25
	mov	x1, x20
	adrp	x2, #3268608  // str "tuxui_"
	add	x2, x2, #1376
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld5554
	mov	x0, x25
	mov	x1, x20
	adrp	x2, #3268608  // str "Ugen_"
	add	x2, x2, #1408
	bl	imp_objc_msgSend
	cbz	w0, Ld5760
Ld5554:
	mov	x0, x25
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld5760
	mov	x0, x25
	mov	x1, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld5760
	ldr	x28, [x19, x26, lsl #3]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	add	x1, sp, #112
	mov	x0, x28
	mov	w2, #64
	bl	imp_method_getReturnType
	ldrb	w8, [sp, #112]
	cmp	w8, #64
	b.ne	Ld5758
	mov	x0, x28
	bl	imp_method_getNumberOfArguments
	cmp	w0, #3
	b.lo	Ld5690
	mov	x27, x0
	str	wzr, [sp, #40]
	mov	w19, #0
	mov	w24, #2
Ld55c8:
	add	x22, sp, #48
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	add	x2, sp, #48
	mov	x0, x28
	mov	x1, x24
	mov	w3, #64
	bl	imp_method_getArgumentType
Ld55ec:
	ldrb	w8, [x22]
	sub	w9, w8, #78
	cmp	w9, #36
	lsl	x9, x23, x9
	and	x9, x9, x21
	ccmp	x9, #0, #4, ls
	b.eq	Ld5610
	add	x22, x22, #1
	b	Ld55ec
Ld5610:
	sxtb	w8, w8
	sub	w9, w8, #35
	cmp	w9, #59
	lsl	x9, x23, x9
	mov	x10, #129
	movk	x10, #41088, lsl #16
	movk	x10, #16961, lsl #32
	movk	x10, #2049, lsl #48
	and	x9, x9, x10
	ccmp	x9, #0, #4, ls
	adrp	x10, #3526656
	b.ne	Ld5660
	sub	w8, w8, #99
	cmp	w8, #16
	b.hi	Ld573c
	lsl	w8, w23, w8
	mov	w9, #16961
	movk	w9, #1, lsl #16
	tst	w8, w9
	b.eq	Ld5674
Ld5660:
	add	w19, w19, #1
Ld5664:
	add	w24, w24, #1
	cmp	w24, w27
	b.ne	Ld55c8
	b	Ld569c
Ld5674:
	mov	w9, #10
	tst	w8, w9
	b.eq	Ld573c
	ldr	w8, [sp, #40]
	add	w8, w8, #1
	str	w8, [sp, #40]
	b	Ld5664
Ld5690:
	mov	w19, #0
	str	wzr, [sp, #40]
	adrp	x10, #3526656
Ld569c:
	cmp	w19, #6
	ldr	x24, [sp, #16]
	b.hi	Ld5744
	ldr	w8, [sp, #40]
	cmp	w8, #8
	ldr	x19, [sp, #24]
	adrp	x22, #3268608  // str "tux_"
	add	x22, x22, #1312
	adrp	x27, #3268608  // str "Attributes"
	add	x27, x27, #1440
	adrp	x28, #3268608  // str "configurationFrom"
	add	x28, x28, #1472
	b.hi	Ld5760
	ldr	w8, [x10, #472]
	cmp	w8, #95
	b.hi	Ld5760
	ldr	x0, [x19, x26, lsl #3]
	bl	imp_method_getName
	adrp	x8, #3526656
	ldr	w8, [x8, #472]
	adrp	x9, #3526656
	add	x9, x9, #480
	str	x0, [x9, x8, lsl #3]
	ldr	x0, [x19, x26, lsl #3]
	bl	imp_method_getImplementation
	adrp	x10, #3526656
	ldr	w8, [x10, #472]
	adrp	x9, #3526656
	add	x9, x9, #1248
	str	x0, [x9, x8, lsl #3]
	add	w8, w8, #1
	str	w8, [x10, #472]
	ldr	x0, [x19, x26, lsl #3]
	adr	x1, #5852
	nop
	bl	imp_method_setImplementation
	ldr	x8, [sp, #32]
	add	w8, w8, #1
	str	x8, [sp, #32]
	b	Ld5760
Ld573c:
	ldp	x24, x19, [sp, #16]
	b	Ld5748
Ld5744:
	ldr	x19, [sp, #24]
Ld5748:
	adrp	x22, #3268608  // str "tux_"
	add	x22, x22, #1312
	adrp	x27, #3268608  // str "Attributes"
	add	x27, x27, #1440
Ld5758:
	adrp	x28, #3268608  // str "configurationFrom"
	add	x28, x28, #1472
Ld5760:
	mov	x0, x25
	bl	imp_objc_release
	add	x26, x26, #1
	ldr	w8, [sp, #44]
	cmp	x26, x8
	b.lo	Ld54e4
	b	Ld5780
Ld577c:
	str	xzr, [sp, #32]
Ld5780:
	mov	x0, x19
	bl	imp_free
	adrp	x23, #3485696
	ldr	x0, [x23, #2560]
	adrp	x8, #3461120
	ldr	x19, [x8, #2712]  // sel log:
	ldr	x8, [sp, #32]
	str	x8, [sp]
	adrp	x2, #3268608  // str "Font: wrapped %u TikTok font factories"
	add	x2, x2, #1504
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3526656
	ldrb	w8, [x8, #264]
	cbnz	w8, Ld57c4
	bl	sub_20edd4
	cbz	w0, Ld5888
Ld57c4:
	add	x8, sp, #112
	adrp	x9, #3182592
	add	x9, x9, #880
	ldp	q0, q1, [x9, #64]
	stp	q0, q1, [x8, #64]
	ldr	q0, [x9, #96]
	str	q0, [x8, #96]
	ldr	x10, [x9, #112]
	str	x10, [x8, #112]
	ldp	q0, q1, [x9]
	stp	q0, q1, [sp, #112]
	ldp	q0, q1, [x9, #32]
	stp	q0, q1, [sp, #144]
	adrp	x8, #3485696
	ldr	x0, [x8, #2624]
	adrp	x8, #3461120
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3477504
	ldr	x1, [x8, #152]  // sel bundlePath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3465216
	ldr	x1, [x8, #432]  // sel fileSystemRepresentation
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x3, #2916352
	add	x3, x3, #3865
	add	x0, sp, #112
	mov	w1, #5
	mov	x2, x22
	bl	sub_3c67c
	ldr	x8, [x23, #2560]
	str	x0, [sp]
	adrp	x2, #3268608  // str "Font: CoreText rebinds in TikTok images: %d"
	add	x2, x2, #1536
	mov	x0, x8
	mov	x1, x19
	bl	imp_objc_msgSend
Ld5888:
	ldur	x8, [x29, #-104]
	adrp	x9, #3108864
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ld58c0
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
Ld58c0:
	bl	imp___stack_chk_fail

// @function d58c4   
sub_d58c4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, Ld58ec
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
Ld58ec:
	adrp	x0, #2916352
	add	x0, x0, #3230
	bl	imp_objc_getClass
	bl	imp_object_getClass
	mov	x19, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #408]  // sel systemFontOfSize:
	adr	x2, #572
	nop
	adrp	x3, #3526656
	add	x3, x3, #304
	bl	imp_MSHookMessageEx
	adrp	x8, #3465216
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	adr	x2, #620
	nop
	adrp	x3, #3526656
	add	x3, x3, #312
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3477504
	ldr	x1, [x8, #64]  // sel boldSystemFontOfSize:
	adr	x2, #664
	nop
	adrp	x3, #3526656
	add	x3, x3, #320
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3477504
	ldr	x1, [x8, #72]  // sel fontWithName:size:
	adr	x2, #708
	nop
	adrp	x3, #3526656
	add	x3, x3, #328
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3469312
	ldr	x1, [x8, #544]  // sel fontWithDescriptor:size:
	adr	x2, #752
	nop
	adrp	x3, #3526656
	add	x3, x3, #336
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2916352
	add	x0, x0, #3237
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x8, #3461120
	ldr	x19, [x8, #3056]  // sel setFont:
	adr	x2, #780
	nop
	adrp	x3, #3526656
	add	x3, x3, #344
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3469312
	ldr	x20, [x8, #3328]  // sel setAttributedText:
	adr	x2, #836
	nop
	adrp	x3, #3526656
	add	x3, x3, #352
	mov	x0, x21
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2916352
	add	x0, x0, #3245
	bl	imp_objc_getClass
	adr	x2, #884
	nop
	adrp	x3, #3526656
	add	x3, x3, #360
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2916352
	add	x0, x0, #3256
	bl	imp_objc_getClass
	adr	x2, #936
	nop
	adrp	x3, #3526656
	add	x3, x3, #368
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2916352
	add	x0, x0, #3268
	bl	imp_objc_getClass
	bl	imp_object_getClass
	mov	x21, x0
	adrp	x8, #3477504
	ldr	x1, [x8, #80]  // sel layoutWithContainer:text:range:
	adr	x2, #972
	nop
	adrp	x3, #3526656
	add	x3, x3, #376
	bl	imp_MSHookMessageEx
	adrp	x8, #3477504
	ldr	x1, [x8, #88]  // sel layoutWithContainer:text:
	adr	x2, #1596
	nop
	adrp	x3, #3526656
	add	x3, x3, #384
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #2916352
	add	x0, x0, #3281
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x8, #3477504
	ldr	x1, [x8, #96]  // sel setTextLayout:
	adr	x2, #2132
	nop
	adrp	x3, #3526656
	add	x3, x3, #392
	bl	imp_MSHookMessageEx
	adr	x2, #3316
	nop
	adrp	x3, #3526656
	add	x3, x3, #400
	mov	x0, x21
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adr	x2, #3376
	nop
	adrp	x3, #3526656
	add	x3, x3, #408
	mov	x0, x21
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2916352
	add	x0, x0, #3289
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3477504
	ldr	x1, [x8, #104]  // sel isDefaultExpandComment
	adr	x2, #3412
	nop
	adrp	x3, #3526656
	add	x3, x3, #416
	bl	imp_MSHookMessageEx
	adrp	x8, #3477504
	ldr	x1, [x8, #112]  // sel isManualExpandComment
	adr	x2, #3416
	nop
	adrp	x3, #3526656
	add	x3, x3, #424
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_MSHookMessageEx

// @function d5b44   
sub_d5b44:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3526656
	ldr	x8, [x8, #304]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_d4164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function d5b90   
sub_d5b90:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3526656
	ldr	x8, [x8, #312]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_d4164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function d5bdc   
sub_d5bdc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3526656
	ldr	x8, [x8, #320]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_d4164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function d5c28   
sub_d5c28:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3526656
	ldr	x8, [x8, #328]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_d4164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function d5c74   
sub_d5c74:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3526656
	ldr	x8, [x8, #336]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_d4164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function d5cc0   
sub_d5cc0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3526656
	ldr	x22, [x8, #344]
	mov	x0, x2
	bl	sub_d4164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x22
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function d5d18   
sub_d5d18:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3526656
	ldr	x22, [x8, #352]
	mov	x0, x2
	bl	sub_d707c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x22
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function d5d70   
sub_d5d70:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3526656
	ldr	x22, [x8, #360]
	mov	x0, x2
	bl	sub_d4164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x22
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function d5dc8   
sub_d5dc8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3526656
	ldr	x22, [x8, #368]
	mov	x0, x2
	bl	sub_d4164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x22
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function d5e20   
sub_d5e20:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x23, x5
	mov	x24, x4
	mov	x20, x3
	mov	x25, x1
	mov	x26, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_d707c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3526656
	ldr	x8, [x8, #376]
	cmp	x0, x20
	b.eq	Ld5fcc
	mov	x0, x26
	mov	x1, x25
	mov	x2, x19
	mov	x3, x21
	mov	x4, x24
	mov	x5, x23
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3465216
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x27, #0
	adrp	x2, #3268608  // str "truncatedLine"
	add	x2, x2, #1568
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, Ld5ff8
	adrp	x8, #3526656
	ldr	x8, [x8, #376]
	mov	x27, #0
	mov	x0, x26
	mov	x1, x25
	mov	x2, x19
	mov	x3, x20
	mov	x4, x24
	mov	x5, x23
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x28
	mov	x1, x27
	bl	sub_d7380
	cbz	w0, Ld600c
	stp	x28, x20, [sp]
	mov	x20, #0
Ld5f2c:
	adrp	x8, #3526656
	ldr	x28, [x8, #376]
	adrp	x8, #1912832
	add	x8, x8, #2584
	ldr	d0, [x8, x20]
	mov	x0, x21
	bl	sub_d759c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	mov	x1, x25
	mov	x2, x19
	mov	x3, x22
	mov	x4, x24
	mov	x5, x23
	blr	x28
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x27
	bl	sub_d7380
	tbz	w0, #0, Ld6028
	mov	x0, x28
	bl	imp_objc_release
	add	x20, x20, #8
	cmp	x20, #32
	b.ne	Ld5f2c
	cmp	x27, #0
	ldr	x22, [sp]
	csel	x0, x22, x27, eq
	bl	imp_objc_retain
	mov	x28, x0
Ld5fbc:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x20, [sp, #8]
	b	Ld6034
Ld5fcc:
	mov	x0, x26
	mov	x1, x25
	mov	x2, x19
	mov	x3, x20
	mov	x4, x24
	mov	x5, x23
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	b	Ld603c
Ld5ff8:
	mov	x0, x28
	bl	imp_objc_retain
	mov	x22, x28
	mov	x28, x0
	b	Ld6034
Ld600c:
	mov	x0, x28
	bl	imp_objc_retain
	mov	x22, x28
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	b	Ld6034
Ld6028:
	mov	x0, x27
	bl	imp_objc_release
	ldp	x22, x20, [sp]
Ld6034:
	mov	x0, x22
	bl	imp_objc_release
Ld603c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue
	stp	x28, x20, [sp]
	b	Ld6080
Ld6080:
	cmp	w1, #1
	b.ne	Ld60a4
	bl	imp_objc_begin_catch
	ldr	x22, [sp]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x28, x0
	bl	imp_objc_end_catch
	b	Ld5fbc
Ld60a4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function d60ac   
sub_d60ac:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x3
	mov	x23, x1
	mov	x24, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_d707c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3522560
	ldr	x8, [x8, #384]
	cmp	x0, x20
	b.eq	Ld6224
	mov	x0, x24
	mov	x1, x23
	mov	x2, x19
	mov	x3, x21
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3461120
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x25, #0
	adrp	x2, #3264512  // str "truncatedLine"
	add	x2, x2, #1568
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	cbz	x25, Ld6248
	adrp	x8, #3522560
	ldr	x8, [x8, #384]
	mov	x25, #0
	mov	x0, x24
	mov	x1, x23
	mov	x2, x19
	mov	x3, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	mov	x1, x25
	bl	sub_d7380
	cbz	w0, Ld6258
	str	x22, [sp, #8]
	mov	x22, #0
	adrp	x28, #1908736
	add	x28, x28, #2584
Ld61a8:
	adrp	x8, #3522560
	ldr	x26, [x8, #384]
	ldr	d0, [x28, x22]
	mov	x0, x21
	bl	sub_d759c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x24
	mov	x1, x23
	mov	x2, x19
	mov	x3, x27
	blr	x26
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x25
	bl	sub_d7380
	tbz	w0, #0, Ld6270
	mov	x0, x26
	bl	imp_objc_release
	add	x22, x22, #8
	cmp	x22, #32
	b.ne	Ld61a8
	cmp	x25, #0
	ldr	x22, [sp, #8]
	csel	x0, x22, x25, eq
	b	Ld625c
Ld6224:
	mov	x0, x24
	mov	x1, x23
	mov	x2, x19
	mov	x3, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	b	Ld6284
Ld6248:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x26, x0
	b	Ld627c
Ld6258:
	mov	x0, x22
Ld625c:
	bl	imp_objc_retain
	mov	x26, x0
Ld6264:
	mov	x0, x25
	bl	imp_objc_release
	b	Ld627c
Ld6270:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x22, [sp, #8]
Ld627c:
	mov	x0, x22
	bl	imp_objc_release
Ld6284:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue
	str	x22, [sp, #8]
	b	Ld62c8
Ld62c8:
	cmp	w1, #1
	b.ne	Ld62ec
	bl	imp_objc_begin_catch
	ldr	x22, [sp, #8]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x26, x0
	bl	imp_objc_end_catch
	b	Ld6264
Ld62ec:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function d62f4   
sub_d62f4:
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x0, Ld6598
	adrp	x8, #3522560
	ldrb	w8, [x8, #264]
	cbz	w8, Ld6598
	str	x19, [sp, #24]
	adrp	x8, #3461120
	ldr	x23, [x8, #1664]  // sel valueForKey:
	mov	x22, #0
	adrp	x2, #3203072  // str "text"
	add	x2, x2, #1984
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #3264512  // str "container"
	add	x2, x2, #1664
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3481600
	ldr	x0, [x8, #3120]
	adrp	x8, #3457024
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3457024
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	x23, #0
	cset	w8, ne
	and	w8, w8, w0
	tbz	w8, #0, Ld65a8
	mov	x0, x22
	bl	sub_d707c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3522560
	ldr	w9, [x8, #2016]
	add	w10, w9, #1
	str	w10, [x8, #2016]
	cmp	w9, #2
	b.gt	Ld64a0
	adrp	x8, #3457024
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	x0, Ld64a0
	adrp	x8, #3481600
	ldr	x26, [x8, #2560]
	adrp	x8, #3104768
	ldr	x8, [x8, #208]
	ldr	x2, [x8]
	adrp	x8, #3469312
	ldr	x1, [x8, #2464]  // sel attribute:atIndex:effectiveRange:
	mov	x0, x22
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #2472]  // sel fontName
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3264512  // str "(re-fonting)"
	add	x8, x8, #1760
	adrp	x9, #3264512  // str "(already ours or untouched)"
	add	x9, x9, #1728
	cmp	x24, x22
	csel	x8, x9, x8, eq
	adrp	x9, #3457024
	ldr	x1, [x9, #2712]  // sel log:
	stp	x0, x8, [sp]
	adrp	x2, #3264512  // str "Font: YYLabel text font=%@ %@"
	add	x2, x2, #1696
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
Ld64a0:
	cmp	x24, x22
	b.eq	Ld65b8
	adrp	x0, #3264512  // str "layoutWithContainer:text:"
	add	x0, x0, #1792
	bl	imp_NSSelectorFromString
	mov	x26, x0
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x8, #3457024
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, Ld65b8
	mov	x0, x27
	mov	x1, x26
	mov	x2, x23
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	cbz	x19, Ld666c
	str	x19, [sp, #16]
	mov	x0, x19
	mov	x1, x21
	bl	sub_d7380
	cbz	w0, Ld65c8
	mov	x19, #0
Ld651c:
	adrp	x8, #1908736
	add	x8, x8, #2584
	ldr	d0, [x8, x19]
	mov	x0, x24
	bl	sub_d759c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x27
	mov	x1, x26
	mov	x2, x23
	mov	x3, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	x28, Ld6578
	mov	x0, x28
	mov	x1, x21
	bl	sub_d7380
	cbz	w0, Ld6678
Ld6578:
	mov	x0, x28
	bl	imp_objc_release
	add	x19, x19, #8
	cmp	x19, #32
	b.ne	Ld651c
	mov	x28, #0
	mov	w19, #1
	b	Ld667c
Ld6598:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x26, x0
	b	Ld670c
Ld65a8:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x26, x0
	b	Ld66f8
Ld65b8:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x26, x0
	b	Ld66f0
Ld65c8:
	adrp	x8, #3522560
	ldr	w9, [x8, #2024]
	add	w10, w9, #1
	str	w10, [x8, #2024]
	ldr	x19, [sp, #16]
	mov	x0, x19
	cmp	w9, #2
	b.gt	Ld666c
	adrp	x8, #3481600
	ldr	x26, [x8, #2560]
	adrp	x8, #3104768
	ldr	x8, [x8, #208]
	ldr	x2, [x8]
	adrp	x8, #3469312
	ldr	x1, [x8, #2464]  // sel attribute:atIndex:effectiveRange:
	mov	x0, x22
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #2472]  // sel fontName
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3457024
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3264512  // str "Font: YYLabel layout re-fonted (%@)"
	add	x2, x2, #1920
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x19, [sp, #16]
	mov	x0, x19
Ld666c:
	bl	imp_objc_retain
	mov	x26, x0
	b	Ld66e8
Ld6678:
	mov	w19, #0
Ld667c:
	adrp	x8, #3522560
	ldr	w9, [x8, #2020]
	add	w10, w9, #1
	str	w10, [x8, #2020]
	cmp	w9, #5
	b.ge	Ld66cc
	adrp	x8, #3481600
	ldr	x0, [x8, #2560]
	adrp	x8, #3264512  // str "made smaller"
	add	x8, x8, #1856
	adrp	x9, #3264512  // str "left in TikTok's face"
	add	x9, x9, #1888
	cmp	w19, #0
	csel	x8, x9, x8, ne
	adrp	x9, #3457024
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #3264512  // str "Font: comment layout %@ to fit TikTok's size"
	add	x2, x2, #1824
	bl	imp_objc_msgSend
Ld66cc:
	cmp	w19, #0
	csel	x0, x21, x28, ne
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x28
	bl	imp_objc_release
	ldr	x19, [sp, #16]
Ld66e8:
	mov	x0, x19
	bl	imp_objc_release
Ld66f0:
	mov	x0, x24
	bl	imp_objc_release
Ld66f8:
	mov	x0, x23
	bl	imp_objc_release
Ld6700:
	ldr	x19, [sp, #24]
	mov	x0, x22
	bl	imp_objc_release
Ld670c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
Ld671c:
	adrp	x8, #3522560
	ldr	x8, [x8, #392]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x26
	blr	x8
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	add	sp, sp, #128
	b	imp_objc_release
	cmp	w1, #1
	b.ne	Ld6784
	bl	imp_objc_begin_catch
	mov	x0, x21
	bl	imp_objc_retain
	mov	x26, x0
	bl	imp_objc_end_catch
	b	Ld6700
	b	Ld6784
Ld6784:
	cmp	w1, #1
	b.ne	Ld67a0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x26, x21
	ldr	x19, [sp, #24]
	b	Ld671c
Ld67a0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function d67a8   
sub_d67a8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3522560
	ldr	x22, [x8, #400]
	mov	x0, x2
	bl	sub_d4164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x22
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function d6800   
sub_d6800:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3522560
	ldr	x22, [x8, #408]
	mov	x0, x2
	bl	sub_d707c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x22
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function d6858   
sub_d6858:
	adrp	x8, #3522560
	ldrb	w8, [x8, #264]
	cbz	w8, Ld686c
	mov	w0, #1
	ret
Ld686c:
	adrp	x8, #3522560
	ldr	x2, [x8, #416]
	br	x2

// @function d6878   
sub_d6878:
	adrp	x8, #3522560
	ldrb	w8, [x8, #264]
	cbz	w8, Ld688c
	mov	w0, #1
	ret
Ld688c:
	adrp	x8, #3522560
	ldr	x2, [x8, #424]
	br	x2

// @function d6898   
sub_d6898:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3481600
	ldr	x0, [x8, #2768]
	adrp	x8, #3457024
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x19, #3522560
	ldr	x8, [x19, #440]
	str	x0, [x19, #440]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #440]
	adrp	x8, #3457024
	ldr	x1, [x8, #3832]  // sel setCountLimit:
	mov	w2, #512
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function d68e8   
sub_d68e8:
	sub	sp, sp, #464
	stp	d15, d14, [sp, #304]
	stp	d13, d12, [sp, #320]
	stp	d11, d10, [sp, #336]
	stp	d9, d8, [sp, #352]
	stp	x28, x27, [sp, #368]
	stp	x26, x25, [sp, #384]
	stp	x24, x23, [sp, #400]
	stp	x22, x21, [sp, #416]
	stp	x20, x19, [sp, #432]
	stp	x29, x30, [sp, #448]
	add	x29, sp, #448
	adrp	x8, #3104768
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_CTFontCopyTraits
	adrp	x8, #3104768
	ldr	x8, [x8, #1136]
	ldr	x2, [x8]
	adrp	x8, #3461120
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	str	x0, [sp, #16]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x28, #3461120
	adrp	x20, #3104768
	ldr	x20, [x20, #528]
	str	x0, [sp, #8]
	cbz	x0, Ld6980
	ldr	x1, [x28, #648]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	b	Ld6984
Ld6980:
	ldr	d8, [x20]
Ld6984:
	str	x19, [sp, #24]
	mov	x0, x19
	bl	imp_CTFontCopyVariation
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3457024
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #160
	str	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #3104768
	ldr	x9, [x9, #504]
	cbz	x0, Ld6b8c
	mov	x25, x0
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
	adrp	x8, #3104768
	ldr	x8, [x8, #488]
	ldr	d10, [x8]
	ldr	d11, [x9]
	adrp	x8, #3104768
	ldr	x8, [x8, #496]
	adrp	x9, #3104768
	ldr	x9, [x9, #536]
	ldr	d12, [x8]
	ldr	d0, [x9]
	str	d0, [sp, #80]
	adrp	x8, #3104768
	ldr	x8, [x8, #520]
	ldr	d0, [x8]
	str	d0, [sp, #64]
	ldr	d0, [x20]
	str	d0, [sp, #48]
	adrp	x8, #3104768
	ldr	x8, [x8, #512]
	ldr	d0, [x8]
	str	d0, [sp, #40]
	mov	w21, #26740
	movk	w21, #30567, lsl #16
	adrp	x8, #1908736
	ldr	d15, [x8, #2536]
	nop
	ldr	d14, [x8, #2544]
	nop
	ldr	d13, [x8, #2552]
	nop
	ldr	d0, [x8, #2560]
	str	d0, [sp, #72]
	nop
	ldr	d0, [x8, #2568]
	str	d0, [sp, #56]
	nop
	ldr	d0, [x8, #2576]
	str	d0, [sp, #32]
Ld6a70:
	mov	x24, #0
	adrp	x8, #3469312
	ldr	x26, [x8, #472]  // sel unsignedIntValue
	adrp	x8, #3457024
	ldr	x27, [x8, #2832]  // sel respondsToSelector:
	ldr	x28, [x28, #648]
Ld6a88:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	Ld6aa0
	mov	x0, x22
	bl	imp_objc_enumerationMutation
Ld6aa0:
	ldr	x8, [sp, #104]
	ldr	x20, [x8, x24, lsl #3]
	mov	x0, x20
	mov	x1, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	cbz	w0, Ld6b5c
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	w0, w21
	b.ne	Ld6b5c
	mov	x0, x22
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	fcmp	d9, d15
	mov	v0.16b, v10.16b
	b.ge	Ld6b54
	fcmp	d9, d14
	mov	v0.16b, v11.16b
	b.ge	Ld6b54
	fcmp	d9, d13
	mov	v0.16b, v12.16b
	b.ge	Ld6b54
	ldr	d0, [sp, #72]
	fcmp	d9, d0
	ldr	d0, [sp, #80]
	b.ge	Ld6b54
	ldr	d0, [sp, #56]
	fcmp	d9, d0
	ldr	d0, [sp, #64]
	b.ge	Ld6b54
	ldp	d0, d1, [sp, #32]
	fcmp	d9, d0
	ldr	d0, [sp, #48]
	fcsel	d0, d0, d1, ge
Ld6b54:
	fcmp	d8, d0
	fcsel	d8, d0, d8, mi
Ld6b5c:
	add	x24, x24, #1
	cmp	x24, x25
	b.lo	Ld6a88
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x0, x22
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x28, #3461120
	cbnz	x0, Ld6a70
Ld6b8c:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3469312
	ldr	x1, [x8, #2472]  // sel fontName
	ldr	x19, [sp, #24]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3461120
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3461120
	ldr	x24, [x8, #616]  // sel containsString:
	adrp	x2, #3264512  // str "black"
	add	x2, x2, #480
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld6c0c
	adrp	x2, #3264512  // str "heavy"
	add	x2, x2, #512
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Ld6c18
Ld6c0c:
	adrp	x8, #3104768
	ldr	x8, [x8, #504]
	b	Ld6c50
Ld6c18:
	adrp	x2, #3264512  // str "semibold"
	add	x2, x2, #544
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld6c48
	adrp	x2, #3264512  // str "demibold"
	add	x2, x2, #576
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Ld6cd0
Ld6c48:
	adrp	x8, #3104768
	ldr	x8, [x8, #536]
Ld6c50:
	ldr	d0, [x8]
	fcmp	d8, d0
	fcsel	d8, d0, d8, mi
Ld6c5c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3104768
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ld6d18
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #448]
	ldp	x20, x19, [sp, #432]
	ldp	x22, x21, [sp, #416]
	ldp	x24, x23, [sp, #400]
	ldp	x26, x25, [sp, #384]
	ldp	x28, x27, [sp, #368]
	ldp	d9, d8, [sp, #352]
	ldp	d11, d10, [sp, #336]
	ldp	d13, d12, [sp, #320]
	ldp	d15, d14, [sp, #304]
	add	sp, sp, #464
	ret
Ld6cd0:
	adrp	x2, #3264512  // str "bold"
	add	x2, x2, #608
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Ld6cf4
	adrp	x8, #3104768
	ldr	x8, [x8, #496]
	b	Ld6c50
Ld6cf4:
	adrp	x2, #3264512  // str "medium"
	add	x2, x2, #640
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Ld6c5c
	adrp	x8, #3104768
	ldr	x8, [x8, #520]
	b	Ld6c50
Ld6d18:
	bl	imp___stack_chk_fail

// @function d6d1c   
sub_d6d1c:
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #3104768
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-8]
	adrp	x8, #3264512  // str "icon"
	add	x8, x8, #672
	adrp	x9, #3264512  // str "icomoon"
	add	x9, x9, #704
	stp	x8, x9, [sp, #8]
	adrp	x8, #3264512  // str "iconfont"
	add	x8, x8, #736
	adrp	x9, #3264512  // str "emoji"
	add	x9, x9, #768
	stp	x8, x9, [sp, #24]
	adrp	x8, #3264512  // str "moji"
	add	x8, x8, #800
	adrp	x9, #3264512  // str "glyph"
	add	x9, x9, #832
	stp	x8, x9, [sp, #40]
	adrp	x8, #3264512  // str "material"
	add	x8, x8, #864
	adrp	x9, #3264512  // str "awesome"
	add	x9, x9, #896
	stp	x8, x9, [sp, #56]
	adrp	x8, #3264512  // str "symbol"
	add	x8, x8, #928
	adrp	x9, #3264512  // str "webfont"
	add	x9, x9, #960
	stp	x8, x9, [sp, #72]
	adrp	x8, #3481600
	ldr	x0, [x8, #2592]
	adrp	x8, #3457024
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #3522560
	ldr	x8, [x9, #456]
	str	x0, [x9, #456]
	mov	x0, x8
	bl	imp_objc_release
	ldur	x8, [x29, #-8]
	adrp	x9, #3104768
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ld6df8
	ldp	x29, x30, [sp, #96]
	add	sp, sp, #112
	ret
Ld6df8:
	bl	imp___stack_chk_fail

// @function d6dfc   
sub_d6dfc:
	stp	d15, d14, [sp, #-144]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	v8.16b, v7.16b
	mov	v9.16b, v6.16b
	mov	v10.16b, v5.16b
	mov	v11.16b, v4.16b
	mov	v12.16b, v3.16b
	mov	v13.16b, v2.16b
	mov	v14.16b, v1.16b
	mov	v15.16b, v0.16b
	mov	x20, x7
	mov	x21, x6
	mov	x22, x5
	mov	x23, x4
	mov	x24, x3
	mov	x25, x2
	mov	x26, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3522560
	ldr	w8, [x8, #472]
	cbz	w8, Ld6f18
	adrp	x9, #3522560
	add	x9, x9, #1248
	adrp	x10, #3522560
	add	x10, x10, #480
Ld6e84:
	ldr	x11, [x10]
	cmp	x11, x26
	b.eq	Ld6ea4
	add	x9, x9, #8
	add	x10, x10, #8
	subs	x8, x8, #1
	b.ne	Ld6e84
	b	Ld6f18
Ld6ea4:
	ldr	x8, [x9]
	cbz	x8, Ld6f18
	mov	v0.16b, v15.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v12.16b
	mov	v4.16b, v11.16b
	mov	v5.16b, v10.16b
	mov	v6.16b, v9.16b
	mov	v7.16b, v8.16b
	mov	x0, x19
	mov	x1, x26
	mov	x2, x25
	mov	x3, x24
	mov	x4, x23
	mov	x5, x22
	mov	x6, x21
	mov	x7, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_d4164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	b	Ld6f1c
Ld6f18:
	mov	x20, #0
Ld6f1c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #144
	b	imp_objc_autoreleaseReturnValue

// @function d6f50   
sub_d6f50:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_CTFontCreateWithName
	ldp	x29, x30, [sp], #16
	b	sub_d6fb4

// @function d6f64   
sub_d6f64:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_CTFontCreateWithNameAndOptions
	ldp	x29, x30, [sp], #16
	b	sub_d6fb4

// @function d6f78   
sub_d6f78:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_CTFontCreateWithFontDescriptor
	ldp	x29, x30, [sp], #16
	b	sub_d6fb4

// @function d6f8c   
sub_d6f8c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_CTFontCreateWithFontDescriptorAndOptions
	ldp	x29, x30, [sp], #16
	b	sub_d6fb4

// @function d6fa0   
sub_d6fa0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_CTFontCreateCopyWithAttributes
	ldp	x29, x30, [sp], #16
	b	sub_d6fb4

// @function d6fb4   
sub_d6fb4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	adrp	x0, #3506176
	add	x0, x0, #368
	ldr	x8, [x0]
	blr	x8
	cbz	x20, Ld7068
	ldrb	w8, [x0]
	cbnz	w8, Ld7068
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3522560
	ldrb	w8, [x8, #264]
	cbz	w8, Ld7010
	mov	x0, x19
	bl	sub_d4164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Ld7018
Ld7010:
	mov	x0, x19
	bl	imp_objc_retain
Ld7018:
	mov	x20, x0
	bl	sub_20ef08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x19
	cbz	x21, Ld7058
	cmp	x21, x19
	b.eq	Ld7058
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_CFRelease
Ld7058:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
Ld7068:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function d707c   
sub_d707c:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3518464
	ldrb	w8, [x8, #264]
	adrp	x0, #3502080
	add	x0, x0, #368
	ldr	x9, [x0]
	blr	x9
	ldrb	w9, [x0]
	cmp	w8, #0
	ccmp	w9, #0, #0, ne
	b.ne	Ld71b8
	adrp	x8, #3477504
	ldr	x0, [x8, #3120]
	adrp	x8, #3452928
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3452928
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Ld71b8
	adrp	x8, #3452928
	ldr	x20, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, Ld71b8
	str	xzr, [sp, #56]
	adrp	x8, #3100672
	ldr	x8, [x8, #208]
	ldr	x21, [x8]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3100672
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	adrp	x8, #1609728
	ldr	d0, [x8, #1776]
	str	d0, [sp, #16]
	adr	x8, #148
	nop
	adrp	x9, #3174400
	add	x9, x9, #1000
	stp	x8, x9, [sp, #24]
	add	x8, sp, #56
	stp	x19, x8, [sp, #40]
	adrp	x8, #3469312
	ldr	x22, [x8, #160]  // sel enumerateAttribute:inRange:options:usingBlock:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	add	x6, sp, #8
	mov	x1, x22
	mov	x2, x21
	mov	x3, #0
	mov	x4, x20
	mov	x5, #0
	bl	imp_objc_msgSend
	ldr	x8, [sp, #56]
	cmp	x8, #0
	csel	x0, x23, x8, eq
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
Ld71b8:
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue

// @function d71d4   
sub_d71d4:
	stp	d9, d8, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x3
	mov	x21, x2
	mov	x22, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3477504
	ldr	x0, [x8, #3112]
	adrp	x8, #3452928
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3452928
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Ld7360
	mov	x0, x19
	bl	sub_d4164
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, x19
	b.eq	Ld7358
	adrp	x8, #3465216
	ldr	x25, [x8, #2472]  // sel fontName
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3452928
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, Ld72ec
	adrp	x8, #3457024
	ldr	x26, [x8, #1616]  // sel pointSize
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	fabd	d8, d8, d0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #1609728
	ldr	d0, [x8, #1856]
	fcmp	d8, d0
	b.pl	Ld72fc
	b	Ld7358
Ld72ec:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
Ld72fc:
	ldr	x8, [x22, #40]
	ldr	x0, [x8]
	cbnz	x0, Ld7334
	ldr	x0, [x22, #32]
	adrp	x8, #3457024
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	ldr	x9, [x22, #40]
	ldr	x8, [x9]
	str	x0, [x9]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x8, [x22, #40]
	ldr	x0, [x8]
Ld7334:
	adrp	x8, #3100672
	ldr	x8, [x8, #208]
	ldr	x2, [x8]
	adrp	x8, #3465216
	ldr	x1, [x8, #3184]  // sel addAttribute:value:range:
	mov	x3, x23
	mov	x4, x21
	mov	x5, x20
	bl	imp_objc_msgSend
Ld7358:
	mov	x0, x23
	bl	imp_objc_release
Ld7360:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	d9, d8, [sp], #96
	b	imp_objc_release

// @function d7380   
sub_d7380:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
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
	mov	w22, #0
	cbz	x19, Ld7534
	cbz	x20, Ld7534
	adrp	x8, #3457024
	ldr	x22, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3260416  // str "rowCount"
	add	x2, x2, #1600
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3461120
	ldr	x23, [x8, #2016]  // sel unsignedIntegerValue
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x2, #3260416  // str "rowCount"
	add	x2, x2, #1600
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x2, #3260416  // str "truncatedLine"
	add	x2, x2, #1568
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	adrp	x2, #3260416  // str "truncatedLine"
	add	x2, x2, #1568
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	adrp	x2, #3260416  // str "textBoundingSize"
	add	x2, x2, #1632
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3469312
	ldr	x26, [x8, #168]  // sel CGSizeValue
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	mov	x0, x27
	bl	imp_objc_release
	adrp	x2, #3260416  // str "textBoundingSize"
	add	x2, x2, #1632
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v9.16b, v1.16b
	cmp	x25, #0
	cset	w26, eq
	cmp	x24, #0
	cset	w24, ne
	mov	x0, x22
	bl	imp_objc_release
	mov	w22, #1
	cmp	x21, x23
	b.hi	Ld7534
	and	w8, w24, w26
	tbnz	w8, #0, Ld7534
	cmp	x25, #0
	cset	w8, eq
	fmov	d0, #2.00000000
	fadd	d0, d9, d0
	fcmp	d8, d0
	cset	w9, gt
	and	w22, w8, w9
Ld7534:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
	b	Ld757c
	b	Ld757c
	b	Ld757c
	b	Ld757c
	b	Ld757c
Ld757c:
	cmp	w1, #1
	b.ne	Ld7594
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	w22, #0
	b	Ld7534
Ld7594:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function d759c   
sub_d759c:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	v8.16b, v0.16b
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x20, [x8, #680]  // sel mutableCopy
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x0, #3502080
	add	x0, x0, #368
	ldr	x8, [x0]
	blr	x8
	mov	x22, x0
	ldrb	w25, [x0]
	mov	w8, #1
	strb	w8, [x0]
	adrp	x8, #3100672
	ldr	x8, [x8, #208]
	ldr	x23, [x8]
	adrp	x8, #3452928
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #3100672
	ldr	x8, [x8, #760]
	str	x8, [sp]
	adrp	x8, #1609728
	ldr	d0, [x8, #1776]
	adr	x8, #136
	nop
	str	d0, [sp, #8]
	adrp	x9, #3174400
	add	x9, x9, #1032
	stp	x8, x9, [sp, #16]
	str	d8, [sp, #40]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #32]
	adrp	x8, #3469312
	ldr	x1, [x8, #160]  // sel enumerateAttribute:inRange:options:usingBlock:
	mov	x6, sp
	mov	x0, x19
	mov	x2, x23
	mov	x3, #0
	mov	x4, x24
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	strb	w25, [x22]
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #144
	b	imp_objc_autoreleaseReturnValue

// @function d76c0   
sub_d76c0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x3
	mov	x21, x2
	mov	x22, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3477504
	ldr	x0, [x8, #3112]
	adrp	x8, #3452928
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3452928
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Ld77a0
	adrp	x8, #3457024
	ldr	x1, [x8, #1616]  // sel pointSize
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	d1, [x22, #40]
	fmul	d0, d0, d1
	mov	x8, #4636737291354636288
	fmov	d1, x8
	fmul	d0, d0, d1
	frinta	d0, d0
	fdiv	d0, d0, d1
	adrp	x8, #1609728
	ldr	d1, [x8, #1952]
	fadd	d0, d0, d1
	adrp	x8, #3457024
	ldr	x1, [x8, #1880]  // sel fontWithSize:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, Ld7798
	ldr	x0, [x22, #32]
	adrp	x8, #3100672
	ldr	x8, [x8, #208]
	ldr	x2, [x8]
	adrp	x8, #3465216
	ldr	x1, [x8, #3184]  // sel addAttribute:value:range:
	mov	x3, x23
	mov	x4, x21
	mov	x5, x20
	bl	imp_objc_msgSend
Ld7798:
	mov	x0, x23
	bl	imp_objc_release
Ld77a0:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function d78b8   
sub_d78b8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #3477504
	ldr	x19, [x8, #2928]
	adrp	x8, #3452928
	ldr	x20, [x8, #2720]  // sel shared
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x1, [x8, #2480]  // sel catalogIDs
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3194880  // str ""
	add	x8, x8, #2368
	cmp	x21, #0
	csel	x2, x8, x21, eq
	adrp	x8, #3457024
	ldr	x1, [x8, #3840]  // sel indexOfObject:
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x8, x22, #101
	mov	x9, #9223372036854775807
	cmp	x22, x9
	csel	x0, xzr, x8, eq
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function d7968   
sub_d7968:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x20, x0
	adrp	x21, #3518464
	ldr	x19, [x21, #2032]
	cbnz	x19, Ld79c8
	adrp	x8, #3477504
	ldr	x0, [x8, #2912]
	adrp	x8, #3457024
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, #2032]
	str	x0, [x21, #2032]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x19, [x21, #2032]
Ld79c8:
	adrp	x8, #3477504
	ldr	x0, [x8, #2576]
	adrp	x8, #3457024
	ldr	x21, [x8, #928]  // sel numberWithInteger:
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3457024
	ldr	x26, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x19
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x19, Ld7a30
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	b	Ld7f94
Ld7a30:
	adrp	x8, #3477504
	ldr	x0, [x8, #2928]
	adrp	x8, #3452928
	ldr	x28, [x8, #2720]  // sel shared
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	sub_d7fc0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3457024
	ldr	x25, [x8, #2496]  // sel badgeForID:
	mov	x0, x23
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, Ld7c00
	adrp	x24, #3477504
	ldr	x23, [x24, #2640]
	adrp	x8, #3457024
	ldr	x1, [x8, #2672]  // sel c1
	mov	x0, x22
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3457024
	ldr	x27, [x8, #2680]  // sel colorFromHex:
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	ldr	x23, [x24, #2640]
	adrp	x8, #3465216
	ldr	x1, [x8, #1800]  // sel c2
	mov	x0, x22
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	adrp	x8, #3477504
	ldr	x0, [x8, #2936]
	adrp	x8, #3457024
	ldr	x1, [x8, #704]  // sel preferredFormat
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3457024
	ldr	x1, [x8, #720]  // sel setOpaque:
	str	x1, [sp, #16]
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3457024
	ldr	x1, [x8, #712]  // sel setScale:
	fmov	d0, #3.00000000
	str	x23, [sp, #64]
	mov	x0, x23
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	adrp	x23, #3518464
	ldr	x24, [x23, #2688]
	cbnz	x24, Ld7ba4
	adrp	x8, #3477504
	ldr	x0, [x8, #2912]
	adrp	x8, #3457024
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, #2688]
	str	x0, [x23, #2688]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x24, [x23, #2688]
Ld7ba4:
	adrp	x8, #3477504
	ldr	x0, [x8, #2576]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x24, #3457024
	cbz	x26, Ld7c08
	mov	x0, x26
	bl	imp_objc_retain
	mov	x23, x0
	b	Ld7e44
Ld7c00:
	mov	x23, #0
	b	Ld7f8c
Ld7c08:
	adrp	x8, #3477504
	ldr	x0, [x8, #2928]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	sub_d7fc0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	x28, Ld7e34
	adrp	x24, #3477504
	ldr	x23, [x24, #2640]
	mov	x0, x28
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	ldr	x23, [x24, #2640]
	mov	x0, x28
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3477504
	ldr	x0, [x8, #2936]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #16]
	mov	w2, #0
	bl	imp_objc_msgSend
	fmov	d0, #3.00000000
	mov	x0, x24
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	adrp	x8, #3477504
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #3457024
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	x8, #4633641066610819072
	fmov	d0, x8
	mov	v1.16b, v0.16b
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #3100672
	ldr	x8, [x8, #760]
	stur	x8, [x29, #-144]
	adrp	x8, #1609728
	ldr	d0, [x8, #1776]
	stur	d0, [x29, #-136]
	adr	x8, #64380
	nop
	adrp	x9, #3174400
	add	x9, x9, #1384
	stp	x8, x9, [x29, #-128]
	ldr	x0, [sp, #40]
	bl	imp_objc_retain
	mov	x27, x0
	stur	x0, [x29, #-112]
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #40]
	stur	x0, [x29, #-104]
	mov	x0, x28
	bl	imp_objc_retain
	stur	x0, [x29, #-96]
	adrp	x8, #3457024
	ldr	x1, [x8, #744]  // sel imageWithActions:
	sub	x2, x29, #144
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	x23, Ld7e00
	adrp	x8, #3518464
	ldr	x8, [x8, #2688]
	str	x8, [sp, #32]
	adrp	x8, #3477504
	ldr	x0, [x8, #2576]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x27
	mov	x27, x0
	adrp	x8, #3457024
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	ldr	x0, [sp, #32]
	mov	x2, x23
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x27, x25
	bl	imp_objc_release
Ld7e00:
	ldur	x0, [x29, #-96]
	bl	imp_objc_release
	ldur	x0, [x29, #-104]
	bl	imp_objc_release
	ldur	x0, [x29, #-112]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	b	Ld7e38
Ld7e34:
	mov	x23, #0
Ld7e38:
	mov	x0, x28
	bl	imp_objc_release
	adrp	x24, #3457024
Ld7e44:
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3477504
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	ldr	x1, [x24, #728]
	mov	x24, #4638144666238189568
	fmov	d0, x24
	mov	v1.16b, v0.16b
	ldr	x28, [sp, #64]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x8, #3100672
	ldr	x8, [x8, #760]
	str	x8, [sp, #72]
	adrp	x8, #1609728
	ldr	d0, [x8, #1776]
	str	d0, [sp, #80]
	adr	x8, #488
	nop
	adrp	x9, #3174400
	add	x9, x9, #1064
	stp	x8, x9, [sp, #88]
	stp	xzr, xzr, [sp, #128]
	dup	v0.2d, x24
	stur	q0, [sp, #144]
	ldr	x0, [sp, #56]
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #104]
	ldr	x0, [sp, #48]
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #112]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x26, x0
	str	x0, [sp, #120]
	adrp	x8, #3457024
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #72
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x27
	bl	imp_objc_release
	cbz	x23, Ld7f54
	adrp	x8, #3518464
	ldr	x27, [x8, #2032]
	adrp	x8, #3477504
	ldr	x0, [x8, #2576]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3457024
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x27
	mov	x2, x23
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
Ld7f54:
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
Ld7f8c:
	mov	x0, x22
	bl	imp_objc_release
Ld7f94:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	b	imp_objc_autoreleaseReturnValue

// @function d7fc0   
sub_d7fc0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	adrp	x8, #3477504
	ldr	x0, [x8, #2928]
	adrp	x8, #3452928
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3457024
	ldr	x1, [x8, #2480]  // sel catalogIDs
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	subs	x20, x20, #101
	b.lt	Ld8058
	adrp	x8, #3448832
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.ge	Ld8058
	adrp	x8, #3448832
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Ld805c
Ld8058:
	mov	x20, #0
Ld805c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function d8078   
sub_d8078:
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
	mov	x8, x1
	mov	x19, x0
	adrp	x9, #3096576
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	str	x9, [sp, #24]
	adrp	x9, #3452928
	ldr	x1, [x9, #2224]  // sel CGContext
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x23, x0
	ldp	d0, d1, [x19, #72]
	fcmp	d0, d1
	fcsel	d0, d0, d1, mi
	adrp	x8, #1900544
	ldr	d1, [x8, #2616]
	fmul	d0, d0, d1
	fmov	d1, #2.00000000
	fmaxnm	d8, d0, d1
	adrp	x26, #3473408
	ldr	x0, [x26, #2696]
	adrp	x8, #3452928
	ldr	x21, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1605632
	ldr	d1, [x8, #1632]
	fmov	d9, #0.50000000
	mov	x1, x21
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3452928
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x27, #3473408
	ldr	x0, [x27, #3200]
	adrp	x8, #3452928
	ldr	x24, [x8, #3680]  // sel bezierPathWithOvalInRect:
	ldp	d0, d1, [x19, #56]
	ldp	d2, d3, [x19, #72]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3452928
	ldr	x1, [x8, #2264]  // sel fill
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x20, x0
	ldr	x0, [x19, #32]
	bl	imp_objc_retainAutorelease
	adrp	x8, #3448832
	ldr	x22, [x8, #3136]  // sel CGColor
	mov	x1, x22
	bl	imp_objc_msgSend
	str	x0, [sp, #8]
	ldr	x0, [x19, #40]
	bl	imp_objc_retainAutorelease
	mov	x1, x22
	bl	imp_objc_msgSend
	str	x0, [sp, #16]
	adrp	x8, #3473408
	ldr	x0, [x8, #2592]
	adrp	x8, #3448832
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x20
	mov	x2, #0
	bl	imp_CGGradientCreateWithColors
	mov	x22, x0
	ldr	x25, [x27, #3200]
	fmul	d4, d8, d9
	ldp	d0, d1, [x19, #56]
	ldp	d2, d3, [x19, #72]
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	bl	imp_CGContextSaveGState
	mov	x0, x25
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	adrp	x8, #3452928
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x23
	bl	imp_CGContextAddPath
	mov	x0, x23
	mov	v0.16b, v8.16b
	bl	imp_CGContextSetLineWidth
	mov	x0, x23
	bl	imp_CGContextReplacePathWithStrokedPath
	mov	x0, x23
	bl	imp_CGContextClip
	adrp	x8, #3096576
	ldr	x8, [x8, #152]
	ldp	d0, d1, [x8]
	mov	x8, #4638144666238189568
	fmov	d2, x8
	mov	x0, x23
	mov	x1, x22
	mov	v3.16b, v2.16b
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x23
	bl	imp_CGContextRestoreGState
	ldr	x23, [x27, #3200]
	adrp	x8, #1605632
	ldr	d0, [x8, #1568]
	fadd	d4, d8, d0
	ldp	d0, d1, [x19, #56]
	ldp	d2, d3, [x19, #72]
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3452928
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	adrp	x8, #1605632
	ldr	d0, [x8, #2000]
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2696]
	adrp	x8, #1605632
	ldr	d1, [x8, #1616]
	fmov	d0, #1.00000000
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3452928
	ldr	x1, [x8, #2272]  // sel setStroke
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3452928
	ldr	x1, [x8, #2296]  // sel stroke
	mov	x0, x23
	bl	imp_objc_msgSend
	ldr	x21, [x19, #48]
	cbz	x21, Ld83b0
	ldp	d8, d9, [x19, #56]
	ldp	d10, d11, [x19, #72]
	fcmp	d10, d11
	fcsel	d14, d10, d11, mi
	adrp	x8, #1605632
	ldr	d0, [x8, #1880]
	fmul	d0, d14, d0
	fmov	d1, #30.00000000
	fmin	d12, d0, d1
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	fmov	d1, #-0.50000000
	fmul	d1, d12, d1
	fadd	d13, d0, d1
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxY
	fsub	d0, d0, d12
	adrp	x8, #1900544
	ldr	d1, [x8, #2624]
	fmul	d1, d14, d1
	fadd	d1, d0, d1
	adrp	x8, #3452928
	ldr	x1, [x8, #736]  // sel drawInRect:
	mov	x0, x21
	mov	v0.16b, v13.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
Ld83b0:
	mov	x0, x22
	bl	imp_CGGradientRelease
	mov	x0, x20
	bl	imp_CGColorSpaceRelease
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3096576
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ld8418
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
	ret
Ld8418:
	bl	imp___stack_chk_fail

// @function d85b0   
sub_d85b0:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	adrp	x8, #3096576
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x23, #3514368
	ldr	x0, [x23, #2040]
	adrp	x8, #3452928
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3448832
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ld869c
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
	adrp	x25, #3448832
Ld863c:
	mov	x26, #0
	ldr	x22, [x25, #3160]
Ld8644:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Ld865c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Ld865c:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x26, lsl #3]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	add	x26, x26, #1
	cmp	x26, x21
	b.lo	Ld8644
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, Ld863c
Ld869c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x23, #2040]
	adrp	x8, #3452928
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	ldur	x8, [x29, #-88]
	adrp	x9, #3096576
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ld86ec
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
Ld86ec:
	bl	imp___stack_chk_fail

// @function d88e8   
sub_d88e8:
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
	sub	sp, sp, #384
	adrp	x8, #3096576
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x1, [x8, #1760]  // sel picture
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3452928
	ldr	x27, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cmp	x20, #0
	ccmp	x0, #0, #4, ne
	b.eq	Ld8b2c
	adrp	x8, #3452928
	ldr	x25, [x8, #1280]  // sel window
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Ld8b2c
	mov	x22, x0
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x23, x0
	b.ne	Ld8b14
	adrp	x8, #3452928
	ldr	x28, [x8, #1552]  // sel isDescendantOfView:
	mov	x0, x20
	mov	x1, x28
	mov	x2, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, Ld8b14
	adrp	x8, #3452928
	ldr	x21, [x8, #2304]  // sel kind
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	x24, #200
	b.ne	Ld8b2c
	str	x25, [sp, #80]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x22, #3448832
	mov	x25, x0
	cmp	x0, x23
	str	x28, [sp, #72]
	stp	x21, x26, [sp, #152]
	b.eq	Ld8cd4
	str	x20, [sp, #144]
	mov	x20, x23
	adrp	x8, #3448832
	mov	x22, x24
	ldr	x24, [x8, #2984]
	adrp	x8, #3465216
	ldr	x26, [x8, #328]  // sel animationKeys
	adrp	x8, #3448832
	ldr	x23, [x8, #3520]  // sel count
	str	x22, [sp, #168]
Ld8a8c:
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	cbnz	x21, Ld8b94
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x25, Ld8b08
	mov	x22, x25
	cmp	x25, x20
	b.ne	Ld8a8c
Ld8b08:
	ldp	x21, x26, [sp, #152]
	mov	x23, x20
	b	Ld8cc8
Ld8b14:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
Ld8b2c:
	mov	x0, x19
	bl	sub_e7b6c
Ld8b34:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3096576
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lda264
	add	sp, sp, #384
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
Ld8b94:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3514368
	mov	w9, #1
	strb	w9, [x8, #2080]
	ldr	x0, [sp, #168]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3457024
	ldr	x22, [x8, #1384]  // sel presentationLayer
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x23, x20
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x25, Ld8cbc
	cbz	x24, Ld8cbc
	adrp	x8, #3448832
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3461120
	ldr	x1, [x8, #2488]  // sel convertRect:toLayer:
	mov	x0, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	bl	imp_CGRectIsNull
	tbnz	w0, #0, Ld8cbc
	fcmp	d8, d8
	b.vs	Ld8cbc
	fabs	d0, d8
	mov	x8, #9218868437227405312
	fmov	d1, x8
	fcmp	d0, d1
	b.eq	Ld8cbc
	fcmp	d9, d9
	b.vs	Ld8cbc
	fabs	d0, d9
	mov	x8, #9218868437227405312
	fmov	d1, x8
	fcmp	d0, d1
	b.eq	Ld8cbc
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldp	x21, x26, [sp, #152]
	ldr	x20, [sp, #144]
	ldr	x24, [sp, #168]
	b	Ld8d10
Ld8cbc:
	mov	x0, x24
	bl	imp_objc_release
	ldp	x21, x26, [sp, #152]
Ld8cc8:
	ldr	x20, [sp, #144]
	ldr	x24, [sp, #168]
	adrp	x22, #3448832
Ld8cd4:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x22, [x22, #3008]
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3452928
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
Ld8d10:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x8, #4641240890982006784
	fmov	d0, x8
	fcmp	d10, d0
	b.gt	Ld8fa8
	mov	x8, #4641240890982006784
	fmov	d0, x8
	fcmp	d11, d0
	b.gt	Ld8fa8
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	stp	d10, d8, [sp, #24]
	mov	v0.16b, v8.16b
	stp	d9, d11, [sp, #8]
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	sub_e7c20
	str	d0, [sp, #104]
	stp	d2, d1, [sp, #56]
	str	d3, [sp, #48]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x28, x24
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	mov	x0, x21
	str	x22, [sp, #88]
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	mov	v11.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_retain
	adrp	x11, #3452928
	adrp	x9, #3452928
	adrp	x10, #3448832
	adrp	x12, #3452928
	cmp	x28, x23
	str	x24, [sp, #168]
	b.eq	Ld9010
	str	x25, [sp, #40]
	adrp	x8, #3452928
	ldr	x23, [x8, #1464]  // sel isHidden
	ldr	x28, [x12, #1472]
	adrp	x8, #3448832
	ldr	x12, [x8, #2984]  // sel layer
	ldr	x8, [x11, #4040]
	stp	x8, x12, [sp, #128]
	ldr	x11, [x9, #192]
	adrp	x8, #3452928
	fmov	d14, #1.00000000
	ldr	x9, [x10, #3512]
	stp	x9, x11, [sp, #112]
	mov	x26, x0
	ldr	x8, [x8, #1480]
	str	x8, [sp, #96]
	mov	x25, x0
	str	x28, [sp, #144]
Ld8e34:
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld9160
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	cmp	x26, x25
	b.eq	Ld8f64
	mov	x0, x26
	bl	sub_e7e2c
	cbz	w0, Ld8f64
	mov	x28, x25
	mov	x0, x26
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #112]
	adrp	x2, #3256320  // str "cld.mask"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
	cbz	w0, Ld8ee8
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x25, x28
	ldr	x24, [sp, #168]
	ldr	x28, [sp, #144]
	b	Ld8f64
Ld8ee8:
	mov	x0, x26
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v13.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v15.16b, v3.16b
	mov	x0, x28
	ldr	x1, [sp, #96]
	mov	v0.16b, v8.16b
	mov	v1.16b, v11.16b
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v0.16b, v10.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v15.16b
	bl	imp_CGRectContainsPoint
	mov	x21, x0
	mov	x0, x25
	mov	x25, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x24, [sp, #168]
	ldr	x28, [sp, #144]
	cbz	w21, Ld9160
Ld8f64:
	fmul	d14, d14, d9
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	x22, Ld8f98
	mov	x26, x22
	cmp	x22, x24
	b.ne	Ld8e34
Ld8f98:
	ldr	x26, [sp, #160]
	ldr	x28, [sp, #40]
	ldr	x21, [sp, #96]
	b	Ld9028
Ld8fa8:
	adrp	x8, #3452928
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.le	Ld8b34
	adrp	x21, #3473408
	ldr	x0, [x21, #2856]
	adrp	x8, #3452928
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #3452928
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3452928
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #3448832
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	b	Ld8b34
Ld9010:
	adrp	x8, #3448832
	ldr	x21, [x8, #1480]  // sel convertPoint:toView:
	fmov	d14, #1.00000000
	mov	x22, x0
	mov	x28, x25
	mov	x25, x0
Ld9028:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x21
	mov	v0.16b, v8.16b
	mov	v1.16b, v11.16b
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v11.16b, v1.16b
	adrp	x8, #3448832
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	mov	x0, x24
	bl	imp_objc_msgSend
	fmov	d15, xzr
	fcmp	d11, d0
	b.mi	Ld96a4
	bl	imp_CACurrentMediaTime
	mov	v9.16b, v0.16b
	cbz	x28, Ld909c
	adrp	x8, #3461120
	ldr	x1, [x8, #336]  // sel coveredAt
	mov	x0, x28
	bl	imp_objc_msgSend
	fsub	d0, d9, d0
	adrp	x8, #1601536
	ldr	d1, [x8, #2976]
	fcmp	d0, d1
	b.le	Ld9178
Ld909c:
	str	x21, [sp, #96]
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Ld91b0
	cmp	x22, x24
	b.eq	Ld91b0
	str	x23, [sp, #144]
	str	x25, [sp, #128]
	adrp	x8, #3444736
	ldr	x23, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	adrp	x21, #3469312
	mov	x25, x22
Ld90fc:
	ldr	x0, [x21, #2824]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	cbnz	w0, Ld9190
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	x22, Ld9150
	mov	x25, x22
	ldr	x8, [sp, #168]
	cmp	x22, x8
	b.ne	Ld90fc
Ld9150:
	ldr	x25, [sp, #128]
	ldr	x24, [sp, #168]
	ldr	x23, [sp, #144]
	b	Ld91b0
Ld9160:
	mov	x0, x26
	bl	imp_objc_release
	fmov	d15, xzr
	ldr	x26, [sp, #160]
	ldr	x28, [sp, #40]
	b	Ld96a4
Ld9178:
	adrp	x8, #3461120
	ldr	x1, [x8, #360]  // sel covered
	mov	x0, x28
	bl	imp_objc_msgSend
	tbz	w0, #0, Ld96a0
	b	Ld96a4
Ld9190:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	mov	x23, x22
	ldr	x25, [sp, #128]
	ldr	x24, [sp, #168]
Ld91b0:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3448832
	ldr	x1, [x8, #1376]  // sel hitTest:withEvent:
	mov	x0, x24
	str	x1, [sp, #120]
	mov	v0.16b, v8.16b
	mov	v1.16b, v11.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	w21, #0
	str	x0, [sp, #136]
	cbz	x23, Ld940c
	mov	x22, x0
	cbz	x0, Ld940c
	mov	x0, x22
	ldr	x21, [sp, #72]
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld9220
	mov	x0, x23
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, Ld9228
Ld9220:
	mov	w21, #0
	b	Ld940c
Ld9228:
	mov	x21, x24
	mov	x24, x25
	str	x28, [sp, #40]
	mov	x0, x22
	bl	imp_objc_retain
	cmp	x0, x21
	b.eq	Ld93dc
	mov	x28, x0
	str	x23, [sp, #144]
	adrp	x8, #3448832
	ldr	x23, [x8, #1536]  // sel backgroundColor
	adrp	x8, #3444736
	ldr	x8, [x8, #3136]  // sel CGColor
	str	x8, [sp, #112]
	adrp	x8, #3448832
	ldr	x8, [x8, #1472]  // sel alpha
	str	x8, [sp]
	adrp	x8, #3444736
	ldr	x26, [x8, #2928]  // sel class
	nop
	ldr	x22, [x8, #2936]
	str	d9, [sp, #128]
Ld9280:
	mov	x0, x24
	ldr	x1, [sp, #72]
	mov	x2, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld93e8
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, Ld9314
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	bl	imp_CGColorGetAlpha
	mov	v9.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	fmov	d0, #0.50000000
	fcmp	d9, d0
	b.lt	Ld931c
	mov	x0, x28
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	fmov	d1, #0.50000000
	fcmp	d0, d1
	b.lt	Ld931c
	b	Ld9340
Ld9314:
	mov	x0, x25
	bl	imp_objc_release
Ld931c:
	adrp	x8, #3469312
	ldr	x0, [x8, #3520]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, Ld9398
Ld9340:
	mov	x0, x28
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v13.16b, v3.16b
	ldr	x0, [sp, #168]
	ldr	x1, [sp, #96]
	mov	v0.16b, v8.16b
	mov	v1.16b, v11.16b
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectContainsPoint
	mov	x21, x0
	b	Ld939c
Ld9398:
	mov	w21, #0
Ld939c:
	ldr	d9, [sp, #128]
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x28
	bl	imp_objc_release
	tbnz	w21, #0, Ld93f0
	cbz	x25, Ld93f0
	mov	x28, x25
	ldr	x8, [sp, #168]
	cmp	x25, x8
	b.ne	Ld9280
	b	Ld93f0
Ld93dc:
	mov	w21, #0
	ldr	x25, [sp, #168]
	b	Ld93f8
Ld93e8:
	mov	w21, #0
	mov	x25, x28
Ld93f0:
	ldr	x26, [sp, #160]
	ldr	x23, [sp, #144]
Ld93f8:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x28, [sp, #40]
	mov	x25, x24
	ldr	x24, [sp, #168]
Ld940c:
	cbz	x28, Ld968c
	adrp	x8, #3461120
	ldr	x1, [x8, #344]  // sel setCovered:
	mov	x0, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #3461120
	ldr	x1, [x8, #352]  // sel setCoveredAt:
	mov	x0, x28
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #3448832
	ldr	x22, [x8, #160]  // sel frame
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectIsEmpty
	tbnz	w0, #0, Ld968c
	str	x23, [sp, #144]
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	fmov	d1, #2.00000000
	fadd	d9, d0, d1
	mov	x0, x24
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	v4.16b, v8.16b
	mov	v5.16b, v9.16b
	bl	imp_CGRectContainsPoint
	cbz	w0, Ld95f0
	mov	x0, x24
	ldr	x1, [sp, #120]
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x8, [sp, #144]
	cbz	x8, Ld9680
	cbz	x23, Ld9680
	str	w21, [sp, #120]
	mov	x0, x23
	ldr	x21, [sp, #72]
	mov	x1, x21
	ldr	x22, [sp, #144]
	mov	x2, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld967c
	mov	x0, x22
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld967c
	str	x25, [sp, #128]
	str	x28, [sp, #40]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, Ld95f8
	mov	x24, x23
	mov	x22, x23
Ld9538:
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [sp, #168]
	cmp	x0, x8
	ldr	x28, [sp, #72]
	b.eq	Ld9604
	mov	x25, x0
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #144]
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w28, #0, Ld9614
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x24, x22
	cbnz	x0, Ld9538
	mov	x24, x22
	b	Ld960c
Ld95f0:
	mov	x23, #0
	b	Ld9680
Ld95f8:
	mov	x22, x23
	mov	x24, x23
	b	Ld960c
Ld9604:
	ldr	x0, [sp, #168]
	bl	imp_objc_release
Ld960c:
	mov	x0, x26
	bl	imp_objc_release
Ld9614:
	ldr	x25, [sp, #128]
	mov	x0, x25
	ldr	x1, [sp, #72]
	mov	x2, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld966c
	mov	x0, x24
	ldr	x21, [sp, #88]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	fadd	d0, d2, d2
	fcmp	d8, d0
	b.lt	Ld966c
	adrp	x8, #3461120
	ldr	x1, [x8, #320]  // sel setCover:
	ldr	x0, [sp, #40]
	mov	x2, x22
	bl	imp_objc_msgSend
Ld966c:
	mov	x0, x24
	bl	imp_objc_release
	ldp	x26, x24, [sp, #160]
	ldr	x28, [sp, #40]
Ld967c:
	ldr	w21, [sp, #120]
Ld9680:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x23, [sp, #144]
Ld968c:
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w21, #0, Ld96a4
Ld96a0:
	mov	v15.16b, v14.16b
Ld96a4:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3461120
	ldr	x1, [x8, #312]  // sel cover
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	fmov	d10, xzr
	fcmp	d15, #0.0
	fmov	d8, xzr
	ldp	d14, d13, [sp, #48]
	b.le	Ld97b0
	fmov	d8, xzr
	cbz	x27, Ld97b0
	mov	x0, x27
	ldr	x21, [sp, #80]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Ld9790
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x23, x0
	b.ne	Ld9780
	adrp	x8, #3448832
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ld9780
	adrp	x8, #3448832
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x8, #1601536
	ldr	d1, [x8, #1648]
	fcmp	d0, d1
	b.pl	Lda0bc
Ld9780:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
Ld9790:
	mov	x0, x22
	bl	imp_objc_release
Ld9798:
	adrp	x8, #3461120
	ldr	x1, [x8, #320]  // sel setCover:
	mov	x0, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	fmov	d8, xzr
Ld97b0:
	fmov	d0, #-1.00000000
	fadd	d0, d14, d0
	fcmp	d8, d0
	fcsel	d11, d15, d10, lt
	adrp	x8, #3448832
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x28
	bl	imp_objc_msgSend
	ldr	d4, [sp, #104]
	fabd	d4, d0, d4
	adrp	x8, #1601536
	ldr	d0, [x8, #1792]
	fcmp	d4, d0
	adrp	x24, #1601536
	adrp	x21, #3469312
	b.gt	Ld9818
	ldr	d4, [sp, #64]
	fabd	d1, d1, d4
	fcmp	d1, d0
	b.gt	Ld9818
	fabd	d1, d2, d13
	fcmp	d1, d0
	b.gt	Ld9818
	fabd	d1, d3, d14
	fcmp	d1, d0
	b.le	Ld9e30
Ld9818:
	adrp	x8, #3510272
	mov	w9, #1
	strb	w9, [x8, #2080]
	ldr	x0, [x21, #2856]
	adrp	x8, #3448832
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #3448832
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3444736
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x28
	ldr	d0, [sp, #104]
	ldr	d1, [sp, #64]
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_objc_msgSend
	adrp	x8, #3448832
	ldr	x22, [x8, #1472]  // sel alpha
Ld9870:
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	fabd	d0, d0, d11
	ldr	d1, [x24, #1856]
	fcmp	d0, d1
	b.le	Ld98a0
	adrp	x8, #3448832
	ldr	x1, [x8, #32]  // sel setAlpha:
	mov	x0, x28
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
Ld98a0:
	fmov	d0, #0.50000000
	fcmp	d8, d0
	str	x27, [sp, #144]
	b.ls	Ld999c
	str	x25, [sp, #128]
	adrp	x22, #3510272
	ldr	x8, [x22, #2696]
	cbnz	x8, Ld98ec
	adrp	x8, #1896448
	add	x8, x8, #2776
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #240]
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x21, x0
	add	x1, sp, #240
	bl	imp_CGColorCreate
	str	x0, [x22, #2696]
	mov	x0, x21
	bl	imp_CGColorSpaceRelease
Ld98ec:
	mov	x25, x26
	adrp	x8, #3444736
	ldr	x22, [x8, #2984]  // sel layer
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3448832
	ldr	x26, [x8, #4040]  // sel mask
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3448832
	ldr	x1, [x8, #192]  // sel name
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x28
	mov	x28, x0
	adrp	x8, #3444736
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3252224  // str "cld.barcut"
	add	x2, x2, #2496
	bl	imp_objc_msgSend
	str	x26, [sp, #136]
	tbz	w0, #0, Ld9a1c
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	b	Ld9a38
Ld999c:
	adrp	x8, #3444736
	ldr	x22, [x8, #2984]  // sel layer
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3448832
	ldr	x1, [x8, #4040]  // sel mask
	str	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x23, Ld9af0
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3448832
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	Ld9af0
Ld9a1c:
	adrp	x8, #3469312
	ldr	x0, [x8, #3496]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Ld9a38:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3444736
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #3252224  // str "cld.barcut"
	add	x2, x2, #2496
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #3510272
	ldr	x2, [x8, #2696]
	adrp	x8, #3444736
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x26
	bl	imp_objc_msgSend
	fsub	d0, d14, d8
	fmov	d1, xzr
	fmaxnm	d3, d0, d1
	adrp	x8, #3444736
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d0, xzr
	mov	x0, x26
	mov	v1.16b, v8.16b
	mov	v2.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3448832
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x26, x25
	mov	x28, x27
	ldr	x25, [sp, #128]
	ldr	x27, [sp, #144]
Ld9af0:
	mov	x0, x28
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	cmp	x0, #200
	b.ne	Lda014
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #152]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #208]
	mov	x0, x28
	str	x22, [sp, #120]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3448832
	ldr	x1, [x8, #184]  // sel sublayers
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3444736
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #176
	add	x3, sp, #240
	str	x22, [sp, #168]
	mov	x0, x22
	str	x1, [sp, #128]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ld9c24
	ldr	x8, [sp, #192]
	ldr	x23, [x8]
Ld9b88:
	mov	x26, #0
	adrp	x8, #3448832
	ldr	x24, [x8, #192]  // sel name
	adrp	x8, #3444736
	ldr	x27, [x8, #3512]  // sel isEqualToString:
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
Ld9ba4:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Ld9bbc
	ldr	x0, [sp, #168]
	bl	imp_objc_enumerationMutation
Ld9bbc:
	ldr	x8, [sp, #184]
	ldr	x25, [x8, x26, lsl #3]
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x27
	adrp	x2, #3252224  // str "cld.rays"
	add	x2, x2, #2560
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w22, #0, Ld9c34
	add	x26, x26, #1
	cmp	x28, x26
	b.ne	Ld9ba4
	add	x2, sp, #176
	add	x3, sp, #240
	ldr	x0, [sp, #168]
	ldr	x1, [sp, #128]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Ld9b88
Ld9c24:
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	mov	x23, #0
	b	Ld9ffc
Ld9c34:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x23, x0
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	cbz	x23, Ld9ffc
	ldr	x28, [sp, #152]
	mov	x0, x28
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w22, ne
	adrp	x24, #3510272
	ldr	x8, [x24, #2144]
	cmp	x8, #0
	cset	w25, ne
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ands	w27, w22, w25
	fcvtas	x8, d13
	ldr	x9, [x24, #2144]
	csel	x9, x9, xzr, ne
	orr	x8, x9, x8, lsl #8
	adrp	x9, #3510272
	ldrb	w9, [x9, #2139]
	cmp	w9, #0
	cset	w9, ne
	tst	w27, w9
	mov	w9, #64
	csel	x9, x9, xzr, ne
	orr	x24, x8, x9
	adrp	x8, #3448832
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3252224  // str "cldSig"
	add	x2, x2, #2592
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3444736
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x26, [sp, #160]
	cbz	x24, Ld9d1c
	cmp	x25, x24
	b.eq	Lda000
Ld9d1c:
	adrp	x8, #3469312
	ldr	x0, [x8, #2576]
	adrp	x8, #3448832
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3452928
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3252224  // str "cldSig"
	add	x3, x3, #2592
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3444736
	ldr	x25, [x8, #3120]  // sel setFrame:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x23
	mov	x1, x25
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_objc_msgSend
	adrp	x8, #3457024
	ldr	x1, [x8, #3552]  // sel setOpacity:
	adrp	x8, #1601536
	ldr	s0, [x8, #2052]
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #1601536
	ldr	d0, [x8, #1680]
	fdiv	d0, d13, d0
	adrp	x8, #1605632
	ldr	d1, [x8, #96]
	fmul	d0, d0, d1
	fmov	d2, #0.50000000
	fmul	d1, d13, d2
	fsub	d9, d1, d0
	fmul	d1, d14, d2
	fsub	d10, d1, d0
	fadd	d8, d0, d0
	adrp	x22, #3469312
	ldr	x21, [x22, #3200]
	fmov	d4, #-2.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	adrp	x8, #3452928
	ldr	x1, [x8, #1672]  // sel bezierPathWithRect:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	tbz	w27, #0, Ld9e64
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	sub_e7ef8
	mov	x29, x29
	b	Ld9e88
Ld9e30:
	adrp	x8, #3448832
	ldr	x22, [x8, #1472]  // sel alpha
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	fabd	d0, d0, d11
	ldr	d1, [x24, #1856]
	fcmp	d0, d1
	b.ls	Lda034
	adrp	x8, #3510272
	mov	w9, #1
	strb	w9, [x8, #2080]
	b	Lda094
Ld9e64:
	ldr	x0, [x22, #3200]
	adrp	x8, #3448832
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
Ld9e88:
	ldr	x22, [sp, #120]
	ldr	x24, [sp, #136]
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3452928
	ldr	x1, [x8, #928]  // sel appendPath:
	mov	x0, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3452928
	ldr	x1, [x8, #1680]  // sel setUsesEvenOddFillRule:
	mov	x0, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x21, #3469312
	ldr	x0, [x21, #3376]
	adrp	x8, #3444736
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3444736
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, Ld9f20
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	b	Ld9f30
Ld9f20:
	ldr	x0, [x21, #3376]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
Ld9f30:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x22
	mov	x1, x25
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_objc_msgSend
	adrp	x8, #3092480
	ldr	x8, [x8, #912]
	ldr	x2, [x8]
	adrp	x8, #3457024
	ldr	x1, [x8, #3000]  // sel setFillRule:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3448832
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3448832
	ldr	x1, [x8, #4056]  // sel setPath:
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #3448832
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x0, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #3469312
	ldr	x0, [x8, #3488]
	adrp	x8, #3489792
	ldr	d0, [x8, #2272]
	adrp	x8, #3510272
	ldrb	w8, [x8, #2139]
	cmp	w8, #0
	cset	w8, ne
	and	w3, w27, w8
	adrp	x8, #3452928
	ldr	x1, [x8, #1792]  // sel spinLayer:seconds:on:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
Ld9ffc:
	ldp	x28, x26, [sp, #152]
Lda000:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x27, [sp, #144]
Lda014:
	adrp	x8, #3465216
	ldr	x0, [x8, #2856]
	adrp	x8, #3444736
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
Lda028:
	mov	x0, x27
	bl	imp_objc_release
	b	Ld8b34
Lda034:
	adrp	x8, #3440640
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3444736
	ldr	x1, [x8, #4040]  // sel mask
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	fmov	d0, #0.50000000
	fcmp	d8, d0
	b.hi	Lda084
	cbz	x23, Lda028
Lda084:
	adrp	x8, #3506176
	mov	w9, #1
	strb	w9, [x8, #2080]
	adrp	x21, #3465216
Lda094:
	ldr	x0, [x21, #2856]
	adrp	x8, #3444736
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #3444736
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	b	Ld9870
Lda0bc:
	mov	x0, x27
	ldr	x1, [sp, #72]
	ldr	x24, [sp, #168]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	tbz	w21, #0, Ld9798
	mov	x0, x27
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	adrp	x8, #3444736
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v9.16b, v2.16b
	str	d3, [sp, #168]
	bl	imp_CGRectGetMaxX
	mov	v8.16b, v0.16b
	ldr	d0, [sp, #104]
	ldr	d1, [sp, #64]
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMinX
	fcmp	d8, d0
	fmov	d8, xzr
	b.le	Ld97b0
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v9.16b
	ldr	d3, [sp, #168]
	bl	imp_CGRectGetMinX
	mov	v8.16b, v0.16b
	ldr	d0, [sp, #104]
	ldr	d1, [sp, #64]
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMaxX
	fcmp	d8, d0
	fmov	d8, xzr
	b.pl	Ld97b0
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v9.16b
	ldr	d3, [sp, #168]
	bl	imp_CGRectGetMinY
	mov	v8.16b, v0.16b
	ldp	d2, d0, [sp, #24]
	ldp	d1, d3, [sp, #8]
	bl	imp_CGRectGetMinY
	fcmp	d8, d0
	fmov	d8, xzr
	b.hi	Ld97b0
	ldp	d2, d0, [sp, #24]
	str	d12, [sp, #136]
	ldp	d12, d3, [sp, #8]
	mov	v1.16b, v12.16b
	bl	imp_CGRectGetMinY
	mov	v8.16b, v0.16b
	mov	v0.16b, v11.16b
	ldr	d1, [sp, #136]
	mov	v2.16b, v9.16b
	ldr	d3, [sp, #168]
	bl	imp_CGRectGetMaxY
	fsub	d8, d8, d0
	ldp	d2, d0, [sp, #24]
	mov	v1.16b, v12.16b
	ldr	d3, [sp, #16]
	bl	imp_CGRectGetMinY
	mov	v12.16b, v0.16b
	ldr	d0, [sp, #104]
	ldr	d1, [sp, #64]
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMinY
	str	d8, [sp, #128]
	fcmp	d8, #0.0
	fmov	d8, xzr
	b.pl	Ld97b0
	fsub	d0, d12, d0
	fmov	d8, xzr
	fmaxnm	d12, d0, d8
	mov	v0.16b, v11.16b
	ldr	d1, [sp, #136]
	mov	v2.16b, v9.16b
	ldr	d3, [sp, #168]
	bl	imp_CGRectGetMaxY
	ldr	d1, [sp, #128]
	fadd	d1, d1, d12
	fmaxnm	d1, d1, d8
	fsub	d8, d0, d1
	ldr	d0, [sp, #104]
	ldr	d1, [sp, #64]
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMinY
	fsub	d8, d8, d0
	b	Ld97b0
Lda264:
	bl	imp___stack_chk_fail

// @function da268   
sub_da268:
	b	sub_da26c

// @function da26c   
sub_da26c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	cmp	x0, #200
	b.ne	Lda34c
	adrp	x21, #3506176
	ldr	x0, [x21, #2768]
	cbnz	x0, Lda400
	adrp	x8, #3465216
	ldr	x0, [x8, #2936]
	adrp	x8, #3444736
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3444736
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3444736
	ldr	x1, [x8, #712]  // sel setScale:
	fmov	d0, #2.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3465216
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #3444736
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	adrp	x8, #1597440
	ldr	d0, [x8, #1680]
	mov	v1.16b, v0.16b
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3444736
	ldr	x1, [x8, #744]  // sel imageWithActions:
	adrp	x2, #3162112
	add	x2, x2, #1672
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, #2768]
	str	x0, [x21, #2768]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, #2768]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	b	Lda408
Lda34c:
	cmp	x0, #101
	b.lt	Lda364
	bl	sub_d7968
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Lda404
Lda364:
	sub	x21, x0, #1
	cmp	x21, #3
	b.ls	Lda378
	mov	x20, #0
	b	Lda408
Lda378:
	adrp	x22, #3506176
	add	x22, x22, #2704
	ldr	x0, [x22, x21, lsl #3]
	cbnz	x0, Lda400
	adrp	x8, #3465216
	ldr	x19, [x8, #2664]
	nop
	ldr	x0, [x8, #2888]
	adrp	x8, #3162112
	add	x8, x8, #1416
	mov	w9, #56
	madd	x8, x21, x9, x8
	ldp	x2, x3, [x8]
	adrp	x8, #3448832
	ldr	x1, [x8, #3352]  // sel dataWithBytesNoCopy:length:freeWhenDone:
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3440640
	ldr	x1, [x8, #3968]  // sel imageWithData:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x22, x21, lsl #3]
	str	x0, [x22, x21, lsl #3]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, x21, lsl #3]
Lda400:
	bl	imp_objc_retain
Lda404:
	mov	x20, x0
Lda408:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function da41c   
sub_da41c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #848
	mov	x19, x1
	adrp	x8, #3088384
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x10, x0
	str	x20, [sp, #56]
	cbz	x20, Ldaa80
	adrp	x8, #3440640
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x10
	stp	x1, x10, [sp, #176]
	bl	imp_objc_msgSend
	ldr	x10, [sp, #184]
	cbz	x0, Ldaa80
	adrp	x8, #3465216
	ldr	x0, [x8, #2968]
	adrp	x8, #3444736
	ldr	x1, [x8, #824]  // sel isMainThread
	str	x1, [sp, #168]
	bl	imp_objc_msgSend
	ldr	x10, [sp, #184]
	cbz	w0, Ldaa80
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	adrp	x8, #3248128  // str "avatarThumb"
	add	x8, x8, #1984
	stp	q0, q0, [sp, #320]
	adrp	x9, #3248128  // str "avatarMedium"
	add	x9, x9, #2016
	adrp	x10, #3248128  // str "avatarLarger"
	add	x10, x10, #2048
	str	x8, [sp, #664]
	str	x9, [sp, #672]
	adrp	x8, #3248128  // str "avatar168x168"
	add	x8, x8, #2080
	adrp	x9, #3248128  // str "avatar300x300"
	add	x9, x9, #2112
	str	x10, [sp, #680]
	str	x8, [sp, #688]
	str	x9, [sp, #696]
	adrp	x21, #3465216
	ldr	x0, [x21, #2592]
	adrp	x8, #3440640
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #664
	str	x1, [sp, #40]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3440640
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #320
	sub	x3, x29, #224
	str	x0, [sp, #24]
	str	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lda9a8
	str	wzr, [sp, #124]
	adrp	x9, #3440640
	ldr	x8, [sp, #336]
	adrp	x22, #3444736
	ldr	x8, [x8]
	str	x8, [sp, #32]
	adrp	x20, #3465216
Lda558:
	mov	x23, #0
	ldr	x25, [x9, #2832]
	ldr	x9, [x22, #1664]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x9, x8, [sp, #8]
	str	x25, [sp, #64]
Lda574:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	ldr	x9, [sp, #32]
	cmp	x8, x9
	b.eq	Lda590
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
Lda590:
	ldr	x8, [sp, #328]
	ldr	x19, [x8, x23, lsl #3]
	mov	x0, x19
	bl	imp_NSSelectorFromString
	mov	x2, x0
	ldr	x0, [sp, #56]
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, Lda5d4
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #8]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	b	Lda5d8
Lda5d4:
	mov	x26, #0
Lda5d8:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	adrp	x8, #3244032  // str "originURLList"
	add	x8, x8, #1728
	str	x8, [sp, #512]
	adrp	x8, #3244032  // str "URLList"
	add	x8, x8, #608
	str	x8, [sp, #520]
	adrp	x8, #3248128  // str "urlList"
	add	x8, x8, #2144
	str	x8, [sp, #528]
	ldr	x0, [x21, #2592]
	add	x2, sp, #512
	ldr	x1, [sp, #40]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #256
	add	x3, sp, #536
	str	x0, [sp, #104]
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x23, [sp, #48]
	cbz	x0, Lda960
	ldr	x8, [sp, #272]
	ldr	x23, [x8]
	stp	x23, x26, [sp, #72]
Lda650:
	mov	x28, #0
	ldr	x9, [x22, #1664]
	adrp	x8, #3440640
	ldr	x19, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
	stp	x27, x9, [sp, #88]
Lda674:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Lda68c
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
Lda68c:
	ldr	x8, [sp, #264]
	ldr	x22, [x8, x28, lsl #3]
	mov	x0, x22
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, Lda6d0
	mov	x0, x26
	ldr	x1, [sp, #96]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	b	Lda6d4
Lda6d0:
	str	xzr, [sp, #128]
Lda6d4:
	ldr	x0, [x21, #2592]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #128]
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, Lda92c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	ldr	x0, [sp, #128]
	bl	imp_objc_retain
	mov	x27, x0
	add	x2, sp, #192
	add	x3, sp, #384
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x28, [sp, #112]
	cbz	x0, Lda914
	ldr	x8, [sp, #208]
	ldr	x21, [x8]
Lda730:
	mov	x28, #0
	adrp	x8, #3444736
	ldr	x9, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #3440640
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	stp	x9, x8, [sp, #152]
	adrp	x8, #3444736
	ldr	x8, [x8, #656]  // sel setObject:forKeyedSubscript:
	str	x8, [sp, #144]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
Lda75c:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	Lda774
	mov	x0, x27
	bl	imp_objc_enumerationMutation
Lda774:
	ldr	x8, [sp, #200]
	ldr	x22, [x8, x28, lsl #3]
	ldr	x0, [x20, #2632]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Lda854
	mov	x0, x22
	bl	sub_daad4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, Lda858
	mov	x0, x26
	bl	imp_objc_retain
	mov	x26, x0
	ldr	x0, [sp, #184]
	bl	imp_objc_retain
	mov	x25, x0
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	cbz	x0, Lda840
	adrp	x8, #3465216
	ldr	x0, [x8, #2968]
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	cbz	w0, Lda840
	bl	sub_e8648
	adrp	x8, #3506176
	ldr	x0, [x8, #2680]
	ldr	x1, [sp, #152]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #160]
	mov	x2, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lda838
	mov	x0, x22
	ldr	x1, [sp, #160]
	adrp	x2, #3248128  // str "*"
	add	x2, x2, #1952
	bl	imp_objc_msgSend
	tbz	w0, #0, Lda870
Lda838:
	mov	x0, x22
	bl	imp_objc_release
Lda840:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	b	Lda858
Lda854:
	mov	x26, #0
Lda858:
	mov	x0, x26
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x23, x28
	b.ne	Lda75c
	b	Lda8f8
Lda870:
	cmp	x22, #0
	adrp	x8, #3248128  // str "*"
	add	x8, x8, #1952
	csel	x2, x25, x8, eq
	adrp	x8, #3506176
	ldr	x0, [x8, #2680]
	ldr	x1, [sp, #144]
	mov	x3, x26
	bl	imp_objc_msgSend
	adrp	x9, #3506176
	ldrb	w8, [x9, #2776]
	tbnz	w8, #0, Lda8d0
	mov	w8, #1
	strb	w8, [x9, #2776]
	mov	x0, #0
	mov	x1, #61952
	movk	x1, #10757, lsl #16
	movk	x1, #1, lsl #32
	bl	imp_dispatch_time
	adrp	x1, #3088384
	ldr	x1, [x1, #808]
	adrp	x2, #3162112
	add	x2, x2, #1752
	bl	imp_dispatch_after
Lda8d0:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cbnz	x22, Lda858
	mov	w8, #1
	str	w8, [sp, #124]
	b	Lda858
Lda8f8:
	add	x2, sp, #192
	add	x3, sp, #384
	mov	x0, x27
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lda730
Lda914:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x21, #3465216
	ldp	x25, x23, [sp, #64]
	ldp	x26, x27, [sp, #80]
	ldr	x28, [sp, #112]
Lda92c:
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x28, x27
	b.ne	Lda674
	add	x2, sp, #256
	add	x3, sp, #536
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x22, #3444736
	cbnz	x0, Lda650
Lda960:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x23, [sp, #48]
	add	x23, x23, #1
	ldr	x8, [sp, #16]
	cmp	x23, x8
	b.ne	Lda574
	add	x2, sp, #320
	sub	x3, x29, #224
	ldr	x0, [sp, #24]
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #3440640
	cbnz	x0, Lda558
	b	Lda9ac
Lda9a8:
	str	wzr, [sp, #124]
Lda9ac:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	w8, [sp, #124]
	and	w19, w8, #0x1
	b	Ldaa1c
	b	Lda9f8
	b	Lda9f8
	mov	x8, x1
	mov	x2, x0
	mov	w19, #0
	b	Ldaa08
	b	Lda9f8
	b	Lda9f8
	b	Lda9f8
	b	Lda9f8
	b	Lda9f8
	b	Lda9f8
	b	Lda9f8
	b	Lda9f8
Lda9f8:
	mov	x8, x1
	mov	x2, x0
	ldr	w9, [sp, #124]
	and	w19, w9, #0x1
Ldaa08:
	mov	x0, x2
	cmp	w8, #1
	b.ne	Ldaacc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
Ldaa1c:
	adrp	x8, #3506176
	ldrb	w8, [x8, #2096]
	ldr	x10, [sp, #184]
	cbz	w8, Ldaa80
	cbz	w19, Ldaa80
	mov	x0, x10
	bl	sub_dabd4
	ldr	x10, [sp, #184]
	cmp	x0, #1
	b.lt	Ldaa80
	adrp	x8, #3506176
	ldrb	w9, [x8, #2777]
	tbnz	w9, #0, Ldaa80
	mov	w9, #1
	strb	w9, [x8, #2777]
	mov	x0, #0
	mov	w1, #33792
	movk	w1, #6103, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #3088384
	ldr	x1, [x1, #808]
	adrp	x2, #3162112
	add	x2, x2, #1784
	bl	imp_dispatch_after
	ldr	x10, [sp, #184]
Ldaa80:
	mov	x0, x10
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3088384
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ldaac8
	add	sp, sp, #848
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
Ldaac8:
	bl	imp___stack_chk_fail
Ldaacc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function daad4   
sub_daad4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x2, x0
	adrp	x8, #3465216
	ldr	x0, [x8, #2792]
	adrp	x8, #3440640
	ldr	x1, [x8, #3944]  // sel URLWithString:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3444736
	ldr	x1, [x8, #2000]  // sel path
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3444736
	ldr	x1, [x8, #416]  // sel lastPathComponent
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3444736
	ldr	x1, [x8, #536]  // sel rangeOfString:
	adrp	x2, #3248128  // str "~"
	add	x2, x2, #2624
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	b.eq	Ldab98
	mov	x2, x0
	adrp	x8, #3444736
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x20
Ldab98:
	adrp	x8, #3440640
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #6
	csel	x0, x19, xzr, hi
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function dabd4   
sub_dabd4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3440640
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, Ldac68
	adrp	x8, #3465216
	ldr	x0, [x8, #2928]
	adrp	x8, #3440640
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3448832
	ldr	x1, [x8, #3952]  // sel frameIDForUID:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3440640
	ldr	x21, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3207168  // str "rays"
	add	x2, x2, #2272
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, Ldac70
	mov	w21, #200
	b	Ldacf0
Ldac68:
	mov	x21, #0
	b	Ldacf8
Ldac70:
	adrp	x2, #3198976  // str "catears"
	add	x2, x2, #1088
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, Ldac90
	mov	w21, #201
	b	Ldacf0
Ldac90:
	adrp	x2, #3198976  // str "catears2"
	add	x2, x2, #1152
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, Ldacb0
	mov	w21, #202
	b	Ldacf0
Ldacb0:
	adrp	x2, #3198976  // str "tilkayo"
	add	x2, x2, #1216
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, Ldacd0
	mov	w21, #203
	b	Ldacf0
Ldacd0:
	adrp	x2, #3198976  // str "lace"
	add	x2, x2, #1280
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w0, #0
	mov	w8, #204
	csel	x21, x8, xzr, ne
Ldacf0:
	mov	x0, x20
	bl	imp_objc_release
Ldacf8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function daee0   
sub_daee0:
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
	sub	sp, sp, #656
	adrp	x8, #3088384
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #2344]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x22, #3444736
	cbz	x0, Ldc254
	adrp	x21, #3465216
	ldr	x0, [x21, #2856]
	adrp	x8, #3444736
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #3444736
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x1, [x22, #1280]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, Ldb068
	str	xzr, [sp, #184]
	add	x1, sp, #184
	mov	x0, x28
	bl	sub_e8bc4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	ldr	x0, [sp, #184]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3444736
	ldr	x25, [x8, #1408]  // sel superview
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, Ldb158
	mov	x27, x22
	adrp	x8, #3440640
	ldr	x26, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	adrp	x21, #3465216
	adrp	x22, #3465216
Ldaffc:
	ldr	x0, [x21, #3072]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ldb090
	ldr	x0, [x22, #3064]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbnz	w0, Ldb090
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x23, x19
	cbnz	x19, Ldaffc
	b	Ldb150
Ldb068:
	adrp	x8, #3448832
	ldr	x1, [x8, #3552]  // sel setOpacity:
	fmov	s0, wzr
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #3440640
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	b	Ldc254
Ldb090:
	adrp	x8, #3436544
	ldr	x19, [x8, #3008]  // sel bounds
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	fmov	d0, #3.00000000
	fmul	d0, d2, d0
	fcmp	d8, d0
	b.pl	Ldb150
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3461120
	ldr	x0, [x8, #2824]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x21, #3461120
	cbz	w22, Ldb154
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	str	x19, [sp, #104]
	mov	x22, x23
	b	Ldb158
Ldb150:
	adrp	x21, #3461120
Ldb154:
	mov	x22, x27
Ldb158:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x23, [sp, #104]
	cbz	x23, Ldb440
	cbz	x22, Ldb440
	adrp	x8, #3436544
	ldr	x26, [x8, #3008]  // sel bounds
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v11.16b, v2.16b
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	adrp	x8, #3440640
	ldr	x1, [x8, #1480]  // sel convertPoint:toView:
	mov	x0, x28
	mov	v0.16b, v8.16b
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v14.16b, v1.16b
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #3440640
	ldr	x24, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x28
	mov	x1, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v12.16b, v2.16b
	adrp	x8, #3481600
	ldr	x1, [x8, #2328]
	mov	x0, x28
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cmp	x19, #0
	mov	x8, #4641240890982006784
	fmov	d0, x8
	fccmp	d12, d0, #4, eq
	fmov	d0, xzr
	fmov	d1, #1.00000000
	fcsel	d15, d1, d0, le
	str	x22, [sp, #96]
	cbnz	x19, Ldb258
	mov	x8, #4641240890982006784
	fmov	d0, x8
	fcmp	d12, d0
	b.gt	Ldb258
	mov	x0, x28
	mov	x1, x23
	bl	sub_e90fc
	mov	v15.16b, v0.16b
Ldb258:
	adrp	x8, #3444736
	ldr	x1, [x8, #208]  // sel superlayer
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3436544
	ldr	x22, [x8, #2984]  // sel layer
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x27, #3502080
	cmp	x19, x23
	ldr	x23, [sp, #104]
	b.eq	Ldb2f8
	adrp	x8, #3444736
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3440640
	ldr	x1, [x8]  // sel addSublayer:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	w8, #1
	strb	w8, [x27, #2120]
Ldb2f8:
	str	x23, [sp, #104]
	adrp	x8, #3452928
	ldr	x1, [x8, #392]  // sel zPosition
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v1.16b, v0.16b
	adrp	x8, #1593344
	ldr	d0, [x8, #2952]
	fcmp	d1, d0
	b.eq	Ldb330
	adrp	x8, #3440640
	ldr	x1, [x8, #240]  // sel setZPosition:
	mov	x0, x20
	bl	imp_objc_msgSend
Ldb330:
	adrp	x8, #3440640
	ldr	x27, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3244032  // str "cldKind"
	add	x2, x2, #2720
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3436544
	ldr	x23, [x8, #2824]  // sel integerValue
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x22, #203
	b.ne	Ldb45c
	str	x23, [sp, #72]
	str	x27, [sp, #88]
	adrp	x8, #1593344
	ldr	d8, [x8, #1624]
	fmul	d9, d11, d8
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x28, [sp, #80]
	cbz	x0, Ldb644
	adrp	x8, #3436544
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x28, [x8, #2936]
	adrp	x21, #3461120
	adrp	x23, #3461120
Ldb3c8:
	ldr	x0, [x21, #3064]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ldb51c
	ldr	x0, [x23, #3072]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	cbnz	w0, Ldb51c
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x27, x19
	cbnz	x19, Ldb3c8
	ldr	x28, [sp, #80]
	adrp	x21, #3461120
	ldr	x23, [sp, #104]
	b	Ldb660
Ldb440:
	ldr	x0, [x21, #2856]
	adrp	x8, #3440640
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	sub_e934c
	b	Ldc240
Ldb45c:
	adrp	x2, #3244032  // str "cldKind"
	add	x2, x2, #2720
	mov	x0, x20
	mov	x24, x27
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3440640
	ldr	x1, [x8, #4072]  // sel removeAnimationForKey:
	adrp	x2, #3244032  // str "cld.orbit"
	add	x2, x2, #3008
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v0.16b, v2.16b
	cmp	x22, #204
	mov	x27, x23
	b.ne	Ldb4d4
	adrp	x8, #1888256
	ldr	d1, [x8, #2632]
	b	Ldb4dc
Ldb4d4:
	adrp	x8, #1593344
	ldr	d1, [x8, #1984]
Ldb4dc:
	fmul	d2, d11, d1
	fabd	d0, d0, d2
	adrp	x8, #1593344
	ldr	d1, [x8, #1880]
	fcmp	d0, d1
	mov	x26, x24
	ldr	x23, [sp, #104]
	b.le	Ldc048
	adrp	x8, #3444736
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	b	Ldc048
Ldb51c:
	stp	d9, d15, [sp, #40]
	stp	d14, d10, [sp, #56]
	ldr	x28, [sp, #80]
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	mov	v14.16b, v1.16b
	mov	v15.16b, v2.16b
	mov	v9.16b, v3.16b
	bl	imp_CGRectGetMinY
	str	d8, [sp, #32]
	mov	v8.16b, v0.16b
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v10.16b, v3.16b
	mov	v0.16b, v13.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v15.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMaxY
	fsub	d0, d10, d0
	fcmp	d8, d0
	fcsel	d12, d8, d0, mi
	mov	v0.16b, v13.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v15.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMinX
	mov	v8.16b, v0.16b
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v10.16b, v2.16b
	mov	v0.16b, v13.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v15.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMaxX
	fsub	d0, d10, d0
	fcmp	d8, d0
	fcsel	d8, d8, d0, mi
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	d0, [sp, #32]
	fmul	d0, d2, d0
	fcmp	d15, d0
	b.pl	Ldb650
	fcmp	d12, d8
	fcsel	d0, d12, d8, mi
	adrp	x8, #1593344
	ldr	d1, [x8, #1880]
	fmul	d1, d11, d1
	nop
	ldr	d2, [x8, #3152]
	fmul	d2, d11, d2
	fadd	d0, d2, d0
	fmov	d2, #-1.00000000
	fadd	d0, d0, d2
	ldp	d2, d15, [sp, #40]
	fcmp	d2, d0
	fcsel	d0, d2, d0, mi
	fcmp	d1, d0
	fcsel	d9, d0, d1, mi
	adrp	x21, #3461120
	ldr	x23, [sp, #104]
	ldp	d14, d10, [sp, #56]
	b	Ldb660
Ldb644:
	ldr	x26, [sp, #88]
	ldr	x23, [sp, #104]
	b	Ldb664
Ldb650:
	adrp	x21, #3461120
	ldr	x23, [sp, #104]
	ldp	d14, d10, [sp, #56]
	ldp	d9, d15, [sp, #40]
Ldb660:
	ldr	x26, [sp, #88]
Ldb664:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x2, #3244032  // str "cldD"
	add	x2, x2, #2752
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3440640
	ldr	x24, [x8, #648]  // sel doubleValue
	mov	x1, x24
	bl	imp_objc_msgSend
	fabd	d0, d0, d11
	adrp	x8, #1593344
	ldr	d1, [x8, #1880]
	fcmp	d0, d1
	adrp	x25, #3436544
	fmov	d13, #0.50000000
	b.le	Ldb6c4
	mov	x0, x22
	bl	imp_objc_release
	b	Ldb708
Ldb6c4:
	adrp	x2, #3244032  // str "cldLim"
	add	x2, x2, #2784
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	fabd	d8, d0, d9
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	fcmp	d8, d13
	b.le	Ldbebc
Ldb708:
	adrp	x24, #3461120
	ldr	x0, [x24, #2576]
	ldr	x27, [x25, #2744]
	mov	x1, x27
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3444736
	ldr	x22, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3244032  // str "cldD"
	add	x3, x3, #2752
	mov	x0, x20
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x24, #2576]
	mov	x1, x27
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x3, #3244032  // str "cldLim"
	add	x3, x3, #2784
	mov	x0, x20
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3444736
	ldr	x22, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	mov	x1, x22
	mov	v2.16b, v11.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #3440640
	ldr	x1, [x8, #184]  // sel sublayers
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3436544
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1593344
	ldr	d0, [x8, #1904]
	fmul	d0, d11, d0
	nop
	ldr	d1, [x8, #2984]
	fmul	d0, d0, d1
	fcmp	d0, d9
	fcsel	d8, d0, d9, mi
	fdiv	d9, d8, d1
	adrp	x8, #3452928
	ldr	x1, [x8, #400]  // sel setAnchorPoint:
	fmov	d1, #1.00000000
	mov	x0, x24
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x24
	mov	x1, x22
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	fmul	d0, d11, d13
	adrp	x8, #1593344
	ldr	d1, [x8, #3152]
	fmul	d1, d11, d1
	adrp	x8, #3448832
	ldr	x1, [x8, #3648]  // sel setPosition:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_retain
	mov	x22, x0
	fcmp	d11, #0.0
	b.ls	Ldbeac
	cbz	x22, Ldbeac
	adrp	x8, #3448832
	ldr	x1, [x8, #3024]  // sel removeAllAnimations
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #3448832
	ldr	x1, [x8, #3792]  // sel position
	str	x22, [sp, #64]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	adrp	x8, #3461120
	ldr	x0, [x8, #3384]
	adrp	x8, #3440640
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	str	x1, [sp, #56]
	adrp	x2, #3244032  // str "position.y"
	add	x2, x2, #2880
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x25, #3461120
	ldr	x0, [x25, #2576]
	mov	x1, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stur	x0, [x29, #-184]
	ldr	x0, [x25, #2576]
	adrp	x8, #1888256
	ldr	d0, [x8, #1800]
	fmul	d0, d11, d0
	fadd	d0, d8, d0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-176]
	ldr	x0, [x25, #2576]
	mov	x1, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-168]
	adrp	x8, #3461120
	ldr	x0, [x8, #2592]
	mov	x21, x8
	adrp	x8, #3436544
	ldr	x28, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #184
	mov	x1, x28
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3444736
	ldr	x1, [x8]  // sel setValues:
	str	x1, [sp, #48]
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x25, #2576]
	adrp	x8, #3436544
	ldr	x24, [x8, #2736]  // sel numberWithInt:
	mov	x1, x24
	str	x24, [sp, #32]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stur	x0, [x29, #-208]
	ldr	x0, [x25, #2576]
	adrp	x8, #1593344
	ldr	d11, [x8, #1656]
	mov	x1, x27
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-200]
	ldr	x0, [x25, #2576]
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-192]
	mov	x25, x21
	ldr	x0, [x21, #2592]
	sub	x2, x29, #208
	mov	x1, x28
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3448832
	ldr	x1, [x8, #3312]  // sel setKeyTimes:
	str	x1, [sp, #40]
	mov	x0, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x21, #3461120
	ldr	x0, [x21, #3704]
	adrp	x8, #3084288
	ldr	x8, [x8, #992]
	ldr	x2, [x8]
	adrp	x8, #3444736
	ldr	x19, [x8, #3080]  // sel functionWithName:
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stur	x0, [x29, #-224]
	ldr	x0, [x21, #3704]
	adrp	x8, #3084288
	ldr	x8, [x8, #976]
	ldr	x2, [x8]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-216]
	ldr	x0, [x25, #2592]
	mov	x21, x25
	sub	x2, x29, #224
	mov	x1, x28
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3448832
	ldr	x1, [x8, #3704]  // sel setTimingFunctions:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3444736
	ldr	x1, [x8, #8]  // sel setDuration:
	str	x1, [sp, #24]
	fmov	d12, #0.50000000
	mov	x0, x23
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	adrp	x8, #3444736
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	str	x1, [sp, #16]
	mov	w8, #2139095040
	fmov	s13, w8
	mov	x0, x23
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	adrp	x8, #3444736
	ldr	x1, [x8, #744]  // sel setRemovedOnCompletion:
	str	x1, [sp, #8]
	mov	x0, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3461120
	ldr	x0, [x8, #3384]
	adrp	x2, #3244032  // str "transform.scale.y"
	add	x2, x2, #2912
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x19, #3461120
	ldr	x0, [x19, #2576]
	adrp	x8, #1593344
	ldr	d8, [x8, #1672]
	mov	x1, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stur	x0, [x29, #-248]
	ldr	x0, [x19, #2576]
	mov	x24, x19
	adrp	x8, #1593344
	ldr	d0, [x8, #2376]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-240]
	ldr	x0, [x24, #2576]
	mov	x1, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-232]
	ldr	x0, [x21, #2592]
	sub	x2, x29, #248
	mov	x24, x28
	mov	x1, x28
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x25
	ldr	x1, [sp, #48]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x19, #3461120
	ldr	x0, [x19, #2576]
	ldr	x28, [sp, #32]
	mov	x1, x28
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #528]
	ldr	x0, [x19, #2576]
	mov	x26, x19
	mov	x1, x27
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #536]
	ldr	x0, [x26, #2576]
	mov	x1, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #544]
	ldr	x0, [x21, #2592]
	add	x2, sp, #528
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x25
	ldr	x1, [sp, #40]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #24]
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #16]
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #8]
	mov	w2, #0
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	stp	x25, x23, [sp, #48]
	stp	x23, x25, [sp, #384]
	ldr	x0, [x21, #2592]
	add	x2, sp, #384
	mov	x1, x24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3436544
	ldr	x28, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #192
	add	x3, sp, #400
	mov	x1, x28
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ldbe44
	mov	x22, x0
	ldr	x8, [sp, #208]
	ldr	x25, [x8]
	adrp	x23, #3444736
	mov	w21, #1114636288
	fmov	s11, #30.00000000
Ldbdc0:
	mov	x24, #0
	ldr	x26, [x23, #816]
Ldbdc8:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	Ldbde0
	mov	x0, x27
	bl	imp_objc_enumerationMutation
Ldbde0:
	ldr	x8, [sp, #200]
	ldr	x0, [x8, x24, lsl #3]
	cbz	x0, Ldbe18
	bl	imp_objc_retain
	mov	x19, x0
	fmov	s1, w21
	mov	v0.16b, v11.16b
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
Ldbe18:
	add	x24, x24, #1
	cmp	x24, x22
	b.lo	Ldbdc8
	add	x2, sp, #192
	add	x3, sp, #400
	mov	x0, x27
	mov	x1, x28
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, Ldbdc0
Ldbe44:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3444736
	ldr	x19, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3244032  // str "cld.hop"
	add	x3, x3, #2944
	ldp	x21, x22, [sp, #56]
	mov	x0, x22
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x3, #3244032  // str "cld.squash"
	add	x3, x3, #2976
	mov	x0, x22
	mov	x1, x19
	ldr	x19, [sp, #48]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldp	x28, x26, [sp, #80]
	adrp	x21, #3461120
	ldr	x23, [sp, #104]
	adrp	x25, #3436544
Ldbeac:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
Ldbebc:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #3440640
	ldr	x1, [x8, #4080]  // sel animationForKey:
	adrp	x2, #3244032  // str "cld.orbit"
	add	x2, x2, #3008
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	ldr	x27, [sp, #72]
	cbnz	x19, Ldc040
	adrp	x8, #3461120
	ldr	x0, [x8, #3480]
	adrp	x8, #3440640
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3194880  // str "transform.rotation.z"
	add	x2, x2, #2816
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x25
	mov	x25, x0
	adrp	x21, #3461120
	ldr	x0, [x21, #2576]
	adrp	x8, #3436544
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3444736
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x21, #2576]
	ldr	x1, [x22, #2744]
	adrp	x8, #1593344
	ldr	d0, [x8, #3392]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3444736
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3444736
	ldr	x1, [x8, #8]  // sel setDuration:
	fmov	d0, #9.00000000
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #3444736
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #3444736
	ldr	x1, [x8, #744]  // sel setRemovedOnCompletion:
	mov	x0, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	cbz	x25, Ldc018
	mov	x0, x25
	bl	imp_objc_retain
	mov	x19, x0
	mov	w8, #1114636288
	fmov	s1, w8
	fmov	s0, #30.00000000
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
	adrp	x8, #3440640
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
Ldc018:
	adrp	x8, #3440640
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3239936  // str "cld.orbit"
	add	x3, x3, #3008
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x21, #3457024
Ldc040:
	mov	x0, x24
	bl	imp_objc_release
Ldc048:
	adrp	x2, #3239936  // str "cldKind"
	add	x2, x2, #2720
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, #204
	b.ne	Ldc0cc
	adrp	x2, #3239936  // str "cldLaceSpin"
	add	x2, x2, #2816
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3436544
	ldr	x24, [x8, #856]  // sel boolValue
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x27, #3497984
	tbz	w25, #0, Ldc0e0
	mov	w22, #1
	b	Ldc11c
Ldc0cc:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3436544
	ldr	x24, [x8, #856]  // sel boolValue
	adrp	x27, #3497984
Ldc0e0:
	adrp	x2, #3239936  // str "cldSpin"
	add	x2, x2, #2848
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w22, Ldc188
	mov	w22, #0
Ldc11c:
	adrp	x8, #3457024
	ldr	x0, [x8, #2576]
	adrp	x8, #3432448
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3440640
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3239936  // str "cldSpin"
	add	x3, x3, #2848
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3457024
	ldr	x0, [x8, #3488]
	adrp	x8, #3477504
	ldr	d0, [x8, #2272]
	adrp	x8, #3440640
	ldr	x1, [x8, #1792]  // sel spinLayer:seconds:on:
	mov	x2, x20
	mov	x3, x22
	bl	imp_objc_msgSend
Ldc188:
	adrp	x8, #3444736
	ldr	x19, [x8, #3792]  // sel position
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fabd	d0, d0, d10
	adrp	x8, #1589248
	ldr	d8, [x8, #1912]
	fcmp	d0, d8
	b.gt	Ldc1c8
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fabd	d0, d1, d14
	fcmp	d0, d8
	b.le	Ldc1e8
Ldc1c8:
	adrp	x8, #3444736
	ldr	x1, [x8, #3648]  // sel setPosition:
	mov	x0, x20
	mov	v0.16b, v10.16b
	mov	v1.16b, v14.16b
	bl	imp_objc_msgSend
	mov	w8, #1
	strb	w8, [x27, #2120]
Ldc1e8:
	adrp	x8, #3444736
	ldr	x1, [x8, #2504]  // sel opacity
	mov	x0, x20
	bl	imp_objc_msgSend
	fcvt	d0, s0
	fabd	d0, d0, d15
	adrp	x8, #1589248
	ldr	d1, [x8, #1856]
	fcmp	d0, d1
	ldr	x22, [sp, #96]
	b.le	Ldc230
	fcvt	s0, d15
	adrp	x8, #3444736
	ldr	x1, [x8, #3552]  // sel setOpacity:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	w8, #1
	strb	w8, [x27, #2120]
Ldc230:
	ldr	x0, [x21, #2856]
	adrp	x8, #3436544
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
Ldc240:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x22, #3436544
Ldc254:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #3477504
	ldr	x1, [x8, #2320]
	mov	x0, x28
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, Ldce50
	ldr	x1, [x22, #1280]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, Ldc44c
	str	xzr, [sp, #176]
	add	x1, sp, #176
	mov	x0, x28
	bl	sub_e8bc4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #176]
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x21, Ldc4b4
	cbz	x20, Ldc4b4
	adrp	x8, #3432448
	ldr	x19, [x8, #3008]  // sel bounds
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v10.16b, v2.16b
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v9.16b, v0.16b
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	adrp	x8, #3436544
	ldr	x1, [x8, #1480]  // sel convertPoint:toView:
	mov	x0, x28
	mov	v0.16b, v9.16b
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	str	d1, [sp, #88]
	mov	x0, x28
	str	x19, [sp, #104]
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3436544
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v12.16b, v2.16b
	adrp	x8, #3477504
	ldr	x1, [x8, #2328]
	mov	x0, x28
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cmp	x19, #0
	mov	x8, #4641240890982006784
	fmov	d0, x8
	fccmp	d12, d0, #4, eq
	fmov	d0, xzr
	fmov	d1, #1.00000000
	fcsel	d11, d1, d0, le
	cbnz	x19, Ldc3bc
	mov	x8, #4641240890982006784
	fmov	d0, x8
	fcmp	d12, d0
	b.gt	Ldc3bc
	mov	x0, x28
	mov	x1, x21
	bl	sub_e90fc
	mov	v11.16b, v0.16b
Ldc3bc:
	adrp	x19, #3457024
	ldr	x0, [x19, #2856]
	adrp	x8, #3436544
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2856]
	adrp	x8, #3436544
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3440640
	ldr	x1, [x8, #208]  // sel superlayer
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3432448
	ldr	x24, [x8, #2984]  // sel layer
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x26, #3457024
	adrp	x27, #3448832
	cmp	x25, x0
	stp	x23, x28, [sp, #72]
	str	x20, [sp, #96]
	b.eq	Ldc4c0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	b	Ldc53c
Ldc44c:
	adrp	x8, #3444736
	ldr	x1, [x8, #2504]  // sel opacity
	mov	x0, x23
	bl	imp_objc_msgSend
	fcmp	s0, #0.0
	b.eq	Ldce50
	adrp	x19, #3457024
	ldr	x0, [x19, #2856]
	adrp	x8, #3436544
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2856]
	adrp	x8, #3436544
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3444736
	ldr	x1, [x8, #3552]  // sel setOpacity:
	fmov	s0, wzr
	mov	x0, x23
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2856]
	adrp	x8, #3436544
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	b	Ldce50
Ldc4b4:
	mov	x0, x28
	bl	sub_e9070
	b	Ldce40
Ldc4c0:
	adrp	x8, #3436544
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3239936  // str "cldBlock"
	add	x2, x2, #2688
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x26, #3360]
	ldr	x1, [x27, #376]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3436544
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x0, x19
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	tbnz	w27, #0, Ldc768
Ldc53c:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	adrp	x8, #3436544
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3432448
	ldr	x27, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #256
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ldc6cc
	str	x22, [sp, #48]
	str	d11, [sp, #56]
	ldr	x8, [sp, #128]
	ldr	x19, [x8]
	adrp	x8, #1589248
	ldr	d0, [x8, #1672]
	fmul	d11, d10, d0
	adrp	x8, #1884160
	ldr	d0, [x8, #1856]
	str	d10, [sp, #64]
	fmul	d8, d10, d0
	adrp	x8, #3436544
	adrp	x9, #3436544
	fmov	d10, #3.00000000
Ldc5d4:
	mov	x20, #0
	ldr	x28, [x8, #160]
	ldr	x25, [x9, #1464]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
Ldc5e8:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	Ldc600
	mov	x0, x26
	bl	imp_objc_enumerationMutation
Ldc600:
	ldr	x8, [sp, #120]
	ldr	x22, [x8, x20, lsl #3]
	ldr	x8, [sp, #96]
	cmp	x8, x22
	b.eq	Ldc6bc
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	mov	v14.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v15.16b, v3.16b
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ldc68c
	mov	v0.16b, v13.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v15.16b
	bl	imp_CGRectGetMidX
	fabd	d0, d0, d9
	fcmp	d0, d10
	b.pl	Ldc68c
	mov	v0.16b, v13.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v15.16b
	bl	imp_CGRectGetMidY
	ldr	d1, [sp, #88]
	fabd	d0, d0, d1
	fcmp	d12, d8
	fccmp	d12, d11, #4, mi
	fccmp	d0, d10, #0, gt
	b.mi	Ldcea8
Ldc68c:
	add	x20, x20, #1
	cmp	x23, x20
	b.ne	Ldc5e8
	add	x2, sp, #112
	add	x3, sp, #256
	mov	x0, x26
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #3436544
	adrp	x9, #3436544
	cbnz	x0, Ldc5d4
Ldc6bc:
	ldp	x23, x28, [sp, #72]
	ldr	x20, [sp, #96]
	ldp	d11, d10, [sp, #56]
	ldr	x22, [sp, #48]
Ldc6cc:
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3440640
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3448832
	ldr	x1, [x8, #384]  // sel insertSublayer:below:
	mov	x2, x23
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3457024
	ldr	x0, [x8, #3360]
	adrp	x8, #3448832
	ldr	x1, [x8, #376]  // sel valueWithNonretainedObject:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3440640
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3239936  // str "cldBlock"
	add	x3, x3, #2688
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
Ldc768:
	adrp	x8, #3436544
	ldr	x25, [x8, #1408]  // sel superview
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, Ldc8dc
	cmp	x26, x21
	b.eq	Ldc8dc
	adrp	x8, #1884160
	ldr	d0, [x8, #1856]
	fmul	d12, d10, d0
	adrp	x8, #3436544
	ldr	x27, [x8, #1536]  // sel backgroundColor
	adrp	x8, #3432448
	ldr	x8, [x8, #2976]  // sel setBackgroundColor:
	str	x8, [sp, #64]
	adrp	x20, #3477504
	adrp	x8, #1589248
	ldr	d13, [x8, #1880]
	adrp	x23, #3477504
Ldc7c4:
	mov	x0, x26
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	fcmp	d2, d12
	fccmp	d3, d12, #0, le
	b.gt	Ldc7fc
	ldr	x1, [x20, #2280]
	mov	x0, x26
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, Ldc830
Ldc7fc:
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	x19, Ldc8d4
	mov	x26, x19
	cmp	x19, x21
	b.ne	Ldc7c4
	b	Ldc8d4
Ldc830:
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x22, Ldc7fc
	mov	x0, x22
	bl	imp_CGColorGetAlpha
	fcmp	d0, d13
	b.mi	Ldc7fc
	ldr	x1, [x23, #2336]
	mov	x0, x26
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbnz	x19, Ldc7fc
	ldr	x1, [x23, #2336]
	mov	x0, x26
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #64]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	b	Ldc7fc
Ldc8d4:
	mov	x26, x19
	ldr	x23, [sp, #72]
Ldc8dc:
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3444736
	ldr	x19, [x8, #3792]  // sel position
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	fabd	d0, d0, d9
	adrp	x8, #1589248
	ldr	d8, [x8, #1912]
	fcmp	d0, d8
	b.gt	Ldc928
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	d0, [sp, #88]
	fabd	d0, d1, d0
	fcmp	d0, d8
	b.le	Ldc94c
Ldc928:
	adrp	x8, #3444736
	ldr	x1, [x8, #3648]  // sel setPosition:
	mov	x0, x23
	mov	v0.16b, v9.16b
	ldr	d1, [sp, #88]
	bl	imp_objc_msgSend
	adrp	x8, #3497984
	mov	w9, #1
	strb	w9, [x8, #2120]
Ldc94c:
	adrp	x8, #3444736
	ldr	x1, [x8, #2504]  // sel opacity
	mov	x0, x23
	bl	imp_objc_msgSend
	fcvt	d0, s0
	fabd	d0, d0, d11
	adrp	x8, #1589248
	ldr	d1, [x8, #1856]
	fcmp	d0, d1
	b.le	Ldc994
	fcvt	s0, d11
	adrp	x8, #3444736
	ldr	x1, [x8, #3552]  // sel setOpacity:
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #3497984
	mov	w9, #1
	strb	w9, [x8, #2120]
Ldc994:
	mov	x0, x28
	bl	imp_objc_retain
	mov	x19, x0
	mov	x26, x0
	cbz	x0, Ldca5c
	mov	x26, x19
	cmp	x21, x19
	b.eq	Ldca5c
	adrp	x8, #3448832
	ldr	x27, [x8, #328]  // sel animationKeys
	adrp	x8, #3432448
	ldr	x28, [x8, #3520]  // sel count
	mov	x22, x19
Ldc9c8:
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cbnz	x20, Ldca48
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x26, Ldca58
	mov	x22, x26
	cmp	x26, x21
	b.ne	Ldc9c8
	b	Ldca58
Ldca48:
	adrp	x8, #3497984
	mov	w9, #1
	strb	w9, [x8, #2120]
	mov	x26, x22
Ldca58:
	ldp	x23, x28, [sp, #72]
Ldca5c:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	sub_e9204
	mov	x25, x0
	adrp	x8, #3497984
	ldrb	w8, [x8, #2139]
	cbz	w8, Ldcab4
	cbz	w25, Ldcab4
	adrp	x8, #3497984
	ldrb	w9, [x8, #2136]
	cmp	x9, #0
	fmov	d0, #4.00000000
	fmul	d0, d10, d0
	fcvtas	x8, d0
	cset	w24, ne
	adrp	x10, #3497984
	ldr	x10, [x10, #2144]
	cmp	w25, #0
	csel	x10, x10, xzr, ne
	lsl	x9, x9, #6
	b	Ldcad8
Ldcab4:
	mov	w24, #0
	mov	x9, #0
	fmov	d0, #4.00000000
	fmul	d0, d10, d0
	fcvtas	x8, d0
	adrp	x10, #3497984
	ldr	x10, [x10, #2144]
	cmp	w25, #0
	csel	x10, x10, xzr, ne
Ldcad8:
	orr	x8, x9, x8, lsl #8
	orr	x22, x8, x10
	adrp	x8, #3436544
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3239936  // str "cldSig"
	add	x2, x2, #2592
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3432448
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x20, x22
	b.eq	Ldce28
	str	w24, [sp, #88]
	adrp	x8, #3457024
	ldr	x0, [x8, #2576]
	adrp	x8, #3436544
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3440640
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3239936  // str "cldSig"
	add	x3, x3, #2592
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	fmov	d0, #1.50000000
	fmul	d9, d10, d0
	adrp	x8, #3440640
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x23
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #3436544
	ldr	x27, [x8, #184]  // sel sublayers
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3432448
	ldr	x28, [x8, #3520]  // sel count
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x20, #3432448
	cbz	x0, Ldcc14
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x20, #3632]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x26, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	b	Ldcc18
Ldcc14:
	mov	x26, #0
Ldcc18:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	Ldcc8c
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x20, #3632]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x27, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	b	Ldcc90
Ldcc8c:
	mov	x27, #0
Ldcc90:
	ldr	x28, [sp, #80]
	ldr	w24, [sp, #88]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	ldr	x20, [sp, #104]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3432448
	ldr	x19, [x8, #3120]  // sel setFrame:
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	fsub	d0, d9, d10
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	mov	x0, x27
	mov	x1, x19
	mov	v1.16b, v0.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #1884160
	ldr	d4, [x8, #2640]
	fmul	d4, d10, d4
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	cbz	w25, Ldcd28
	bl	sub_e7ef8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w20, #0
	mov	w19, #1
	b	Ldcd50
Ldcd28:
	adrp	x8, #3457024
	ldr	x0, [x8, #3200]
	adrp	x8, #3436544
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w19, #0
	mov	w20, #1
Ldcd50:
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	adrp	x8, #3436544
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3436544
	ldr	x1, [x8, #4056]  // sel setPath:
	mov	x0, x27
	bl	imp_objc_msgSend
	cbz	w20, Ldcd84
	mov	x0, x22
	bl	imp_objc_release
Ldcd84:
	cbz	w19, Ldcd90
	mov	x0, x22
	bl	imp_objc_release
Ldcd90:
	adrp	x8, #1884160
	ldr	d0, [x8, #2616]
	fmul	d0, d10, d0
	fmov	d1, #3.00000000
	fmaxnm	d0, d0, d1
	adrp	x8, #3436544
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x8, #3436544
	ldr	x1, [x8, #2000]  // sel path
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3440640
	ldr	x1, [x8, #1104]  // sel setShadowPath:
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x20, #3457024
	ldr	x0, [x20, #3488]
	adrp	x22, #3477504
	ldr	d0, [x22, #2272]
	adrp	x8, #3440640
	ldr	x19, [x8, #1792]  // sel spinLayer:seconds:on:
	mov	x1, x19
	mov	x2, x26
	mov	x3, x24
	bl	imp_objc_msgSend
	ldr	x0, [x20, #3488]
	ldr	d0, [x22, #2272]
	mov	x1, x19
	mov	x2, x27
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
Ldce28:
	adrp	x8, #3457024
	ldr	x0, [x8, #2856]
	adrp	x8, #3436544
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	ldr	x20, [sp, #96]
Ldce40:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
Ldce50:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3080192
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ldced8
	add	sp, sp, #656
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
Ldcea8:
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldp	x23, x28, [sp, #72]
	ldr	x20, [sp, #96]
	ldp	d11, d10, [sp, #56]
	b	Ldc6cc
Ldced8:
	bl	imp___stack_chk_fail

// @function dcedc   
sub_dcedc:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x4
	mov	x21, x3
	mov	x22, x2
	mov	x23, x1
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x20, Ldcf18
	mov	x8, #4607182418800017408
	str	x8, [x20]
Ldcf18:
	adrp	x8, #3432448
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, Ldcf4c
	adrp	x8, #3432448
	ldr	x24, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3219456  // str "none"
	add	x2, x2, #1120
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, Ldcf54
Ldcf4c:
	mov	x20, #0
	b	Ldd144
Ldcf54:
	adrp	x2, #3198976  // str "rays"
	add	x2, x2, #2272
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Ldcf88
	cbz	x20, Ldcf78
	mov	x8, #4611686018427387904
	str	x8, [x20]
Ldcf78:
	mov	w0, #200
	bl	sub_da26c
	mov	x29, x29
	b	Ldcfcc
Ldcf88:
	adrp	x2, #3190784  // str "lace"
	add	x2, x2, #1280
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Ldcfd8
	cbz	x20, Ldcfb8
	mov	x8, #15728
	movk	x8, #55050, lsl #16
	movk	x8, #28835, lsl #32
	movk	x8, #16373, lsl #48
	str	x8, [x20]
Ldcfb8:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x21
	bl	sub_dd168
	mov	x29, x29
Ldcfcc:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Ldd144
Ldcfd8:
	adrp	x2, #3190784  // str "catears"
	add	x2, x2, #1088
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, Ldcffc
	mov	w22, #0
	mov	w0, #201
	b	Ldd040
Ldcffc:
	adrp	x2, #3190784  // str "catears2"
	add	x2, x2, #1152
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, Ldd020
	mov	w22, #0
	mov	w0, #202
	b	Ldd040
Ldd020:
	adrp	x2, #3186688  // str "tilkayo"
	add	x2, x2, #1216
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Ldd134
	mov	w22, #1
	mov	w0, #203
Ldd040:
	bl	sub_dd5b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Ldd138
	tbz	w22, #0, Ldd110
	cbz	x20, Ldd06c
	mov	x8, #-7378697629483820647
	movk	x8, #39322
	movk	x8, #16377, lsl #48
	str	x8, [x20]
Ldd06c:
	adrp	x8, #3452928
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #3432448
	ldr	x1, [x8, #3672]  // sel initWithSize:
	mov	x8, #4639833516098453504
	fmov	d0, x8
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #3076096
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	adrp	x8, #1585152
	ldr	d0, [x8, #1776]
	str	d0, [sp, #16]
	adr	x8, #1744
	nop
	adrp	x9, #3076096
	add	x9, x9, #3984
	stp	x8, x9, [sp, #24]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #40]
	adrp	x8, #1880064
	ldr	q0, [x8, #2736]
	stur	q0, [sp, #48]
	adrp	x8, #3432448
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #8
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	Ldd13c
Ldd110:
	cbz	x20, Ldd120
	mov	x8, #3689348814741910323
	movk	x8, #16371, lsl #48
	str	x8, [x20]
Ldd120:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x20, x0
	b	Ldd13c
Ldd134:
	mov	x21, #0
Ldd138:
	mov	x20, #0
Ldd13c:
	mov	x0, x21
	bl	imp_objc_release
Ldd144:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue

// @function dd168   
sub_dd168:
	sub	sp, sp, #352
	stp	d9, d8, [sp, #240]
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x20, x2
	mov	x22, x1
	mov	x21, x0
	adrp	x28, #3493888
	ldr	x8, [x28, #2784]
	cbnz	x8, Ldd1d0
	adrp	x8, #3452928
	ldr	x0, [x8, #2912]
	adrp	x8, #3432448
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x28, #2784]
	str	x0, [x28, #2784]
	mov	x0, x8
	bl	imp_objc_release
Ldd1d0:
	adrp	x8, #3452928
	ldr	x0, [x8, #2632]
	adrp	x8, #3432448
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x22, x20, [sp, #8]
	str	x21, [sp]
	adrp	x2, #3235840  // str "%ld/%d/%d"
	add	x2, x2, #3040
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x28, #2784]
	adrp	x8, #3432448
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cbz	x24, Ldd24c
	ldr	x0, [x28, #2784]
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Ldd580
Ldd24c:
	adrp	x25, #3493888
	ldr	x0, [x25, #2792]
	cbnz	x0, Ldd2f0
	adrp	x8, #3452928
	ldr	x0, [x8, #2624]
	adrp	x8, #3428352
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3440640
	ldr	x1, [x8, #2208]  // sel pathForResource:ofType:
	adrp	x2, #3235840  // str "cld_frame_lace_strip"
	add	x2, x2, #3072
	adrp	x3, #3223552  // str "png"
	add	x3, x3, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x23, Ldd2d0
	adrp	x8, #3452928
	ldr	x0, [x8, #2664]
	adrp	x8, #3428352
	ldr	x1, [x8, #3840]  // sel imageWithContentsOfFile:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Ldd2d4
Ldd2d0:
	mov	x0, #0
Ldd2d4:
	ldr	x8, [x25, #2792]
	str	x0, [x25, #2792]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x25, #2792]
Ldd2f0:
	adrp	x8, #3432448
	ldr	x23, [x8, #2136]  // sel CGImage
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, Ldd348
	adrp	x8, #1880064
	ldr	d0, [x8, #2648]
	mov	x8, #4638144666238189568
	fmov	d2, x8
	adrp	x8, #1589248
	ldr	d4, [x8, #384]
	mov	v1.16b, v0.16b
	mov	v3.16b, v2.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	cbz	x21, Ldd350
	adrp	x8, #3452928
	ldr	x0, [x8, #3488]
	tbz	w22, #0, Ldd368
	adrp	x8, #3436544
	ldr	x1, [x8, #1768]  // sel spinPathForShape:inRect:
	b	Ldd370
Ldd348:
	mov	x20, #0
	b	Ldd580
Ldd350:
	adrp	x8, #3452928
	ldr	x0, [x8, #3200]
	adrp	x8, #3432448
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	bl	imp_objc_msgSend
	b	Ldd378
Ldd368:
	adrp	x8, #3436544
	ldr	x1, [x8, #696]  // sel avatarPathForShape:inRect:
Ldd370:
	mov	x2, x21
	bl	imp_objc_msgSend
Ldd378:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	stur	xzr, [x29, #-112]
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-144]
	stur	q0, [x29, #-160]
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3432448
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	adr	x2, #50084
	nop
	sub	x1, x29, #160
	bl	imp_CGPathApply
	ldur	x24, [x29, #-152]
	cmp	x24, #7
	b.hi	Ldd3d0
	ldur	x0, [x29, #-160]
	bl	imp_free
	mov	x20, #0
	b	Ldd578
Ldd3d0:
	lsl	x0, x24, #3
	bl	imp_malloc
	mov	x22, x0
	str	xzr, [x0]
	ldur	x8, [x29, #-160]
	add	x26, x8, #16
	fmov	d9, xzr
	mov	w27, #1
	fmov	d8, xzr
Ldd3f4:
	ldp	d0, d1, [x26]
	ldp	d2, d3, [x26, #-16]
	fmul	d4, d2, d1
	fmul	d5, d0, d3
	fsub	d4, d4, d5
	fadd	d8, d8, d4
	fsub	d0, d0, d2
	fsub	d1, d1, d3
	bl	imp_hypot
	fadd	d9, d9, d0
	str	d9, [x22, x27, lsl #3]
	add	x27, x27, #1
	add	x26, x26, #16
	cmp	x24, x27
	b.ne	Ldd3f4
	ldr	x0, [x25, #2792]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	bl	imp_CGImageGetWidth
	mov	x25, x0
	mov	x0, x24
	bl	imp_CGImageGetHeight
	mov	x26, x0
	adrp	x8, #3452928
	ldr	x0, [x8, #2936]
	adrp	x8, #3432448
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3432448
	ldr	x1, [x8, #712]  // sel setScale:
	fmov	d0, #3.00000000
	bl	imp_objc_msgSend
	adrp	x8, #3432448
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	x0, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3452928
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #3432448
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	adrp	x8, #1880064
	ldr	d0, [x8, #2656]
	mov	v1.16b, v0.16b
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x8, #3076096
	ldr	x8, [x8, #760]
	str	x8, [sp, #32]
	adrp	x8, #1585152
	ldr	d0, [x8, #1776]
	str	d0, [sp, #40]
	adr	x8, #50292
	nop
	adrp	x9, #3149824
	add	x9, x9, #1816
	stp	x8, x9, [sp, #48]
	str	d9, [sp, #64]
	ldp	q0, q1, [x29, #-160]
	stur	q0, [sp, #72]
	stur	q1, [sp, #88]
	ldur	q0, [x29, #-128]
	stur	q0, [sp, #104]
	ldur	x8, [x29, #-112]
	stp	x8, x22, [sp, #120]
	stp	x25, x24, [sp, #136]
	str	x26, [sp, #152]
	str	d8, [sp, #160]
	strb	w20, [sp, #168]
	adrp	x8, #3432448
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #32
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_free
	ldur	x0, [x29, #-160]
	bl	imp_free
	cbz	x20, Ldd570
	ldr	x0, [x28, #2784]
	adrp	x8, #3432448
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
Ldd570:
	mov	x0, x23
	bl	imp_objc_release
Ldd578:
	mov	x0, x21
	bl	imp_objc_release
Ldd580:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	ldp	d9, d8, [sp, #240]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue

// @function dd5b0   
sub_dd5b0:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x24, #3493888
	ldr	x20, [x24, #2800]
	cbnz	x20, Ldd608
	adrp	x8, #3452928
	ldr	x0, [x8, #2912]
	adrp	x8, #3432448
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #2800]
	str	x0, [x24, #2800]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x20, [x24, #2800]
Ldd608:
	adrp	x25, #3452928
	ldr	x0, [x25, #2576]
	adrp	x8, #3432448
	ldr	x21, [x8, #928]  // sel numberWithInteger:
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3432448
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x20, Ldd66c
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	b	Ldd758
Ldd66c:
	adrp	x8, #3452928
	ldr	x0, [x8, #2624]
	adrp	x8, #3428352
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3235840  // str "cld_frame_catears"
	add	x8, x8, #3168
	adrp	x9, #3235840  // str "cld_frame_catears2"
	add	x9, x9, #3136
	cmp	x19, #202
	csel	x8, x9, x8, eq
	adrp	x9, #3235840  // str "cld_frame_tilkayo"
	add	x9, x9, #3104
	cmp	x19, #203
	csel	x2, x9, x8, eq
	adrp	x8, #3440640
	ldr	x1, [x8, #2208]  // sel pathForResource:ofType:
	adrp	x3, #3223552  // str "png"
	add	x3, x3, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, Ldd74c
	adrp	x8, #3452928
	ldr	x0, [x8, #2664]
	adrp	x8, #3428352
	ldr	x1, [x8, #3840]  // sel imageWithContentsOfFile:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, Ldd750
	ldr	x24, [x24, #2800]
	ldr	x0, [x25, #2576]
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3432448
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x24
	mov	x2, x23
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	b	Ldd750
Ldd74c:
	mov	x23, #0
Ldd750:
	mov	x0, x22
	bl	imp_objc_release
Ldd758:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function dd77c   
sub_dd77c:
	ldr	x8, [x0, #32]
	mov	x9, #4639833516098453504
	fmov	d0, x9
	ldp	d2, d3, [x0, #40]
	fsub	d0, d0, d2
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	mov	x9, #4631670741773844480
	fmov	d1, x9
	fsub	d1, d1, d3
	adrp	x9, #3432448
	ldr	x1, [x9, #736]  // sel drawInRect:
	mov	x0, x8
	b	imp_objc_msgSend

// @function dd7b4   
sub_dd7b4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3428352
	ldr	x20, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3186688  // str "catears"
	add	x2, x2, #1088
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, Ldd7f8
	mov	w0, #201
	bl	sub_dd5b0
	mov	x29, x29
	b	Ldd844
Ldd7f8:
	adrp	x2, #3186688  // str "catears2"
	add	x2, x2, #1152
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, Ldd820
	mov	w0, #202
	bl	sub_dd5b0
	mov	x29, x29
	b	Ldd844
Ldd820:
	adrp	x2, #3186688  // str "tilkayo"
	add	x2, x2, #1216
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, Ldd868
	mov	w0, #203
	bl	sub_dd5b0
	mov	x29, x29
Ldd844:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ldd84c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
Ldd868:
	adrp	x2, #3186688  // str "lace"
	add	x2, x2, #1280
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, Ldd8f8
	adrp	x8, #3452928
	ldr	x0, [x8, #3368]
	adrp	x8, #3432448
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3436544
	ldr	x1, [x8, #560]  // sel traitCollection
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3436544
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	cmp	x0, #2
	cset	w2, eq
	mov	x0, #0
	mov	w1, #0
	bl	sub_dd168
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	Ldd84c
Ldd8f8:
	mov	x20, #0
	b	Ldd84c

// @function dd900   
sub_dd900:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x28, #3493888
	ldrb	w21, [x28, #2136]
	adrp	x25, #3493888
	ldrb	w26, [x25, #2137]
	adrp	x22, #3493888
	ldrb	w20, [x22, #2138]
	adrp	x8, #3493888
	ldrb	w9, [x8, #2139]
	nop
	ldrb	w8, [x8, #2096]
	stp	w8, w9, [sp, #8]
	adrp	x24, #3493888
	ldr	x23, [x24, #2144]
	adrp	x27, #3493888
	ldr	x0, [x27, #2152]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3473408
	ldr	d8, [x8, #2272]
	bl	sub_dda24
	ldrb	w8, [x28, #2136]
	ldr	x9, [x24, #2144]
	ldrb	w10, [x22, #2138]
	cmp	w20, w10
	ccmp	w21, w8, #0, eq
	ccmp	x23, x9, #0, eq
	b.ne	Ldd9e8
	ldrb	w8, [x25, #2137]
	eor	w8, w26, w8
	tbnz	w8, #0, Ldd9e8
	ldr	x2, [x27, #2152]
	adrp	x8, #3432448
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Ldd9e8
	adrp	x8, #3493888
	ldrb	w8, [x8, #2139]
	ldr	w9, [sp, #12]
	cmp	w9, w8
	b.ne	Ldd9e8
	adrp	x8, #3473408
	ldr	d0, [x8, #2272]
	adrp	x8, #3493888
	ldrb	w8, [x8, #2096]
	fcmp	d8, d0
	ldr	w9, [sp, #8]
	ccmp	w9, w8, #0, eq
	b.eq	Ldd9fc
Ldd9e8:
	adrp	x0, #3076096
	ldr	x0, [x0, #808]
	adrp	x1, #3149824
	add	x1, x1, #1096
	bl	imp_dispatch_async
Ldd9fc:
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #128
	b	imp_objc_release

// @function dda24   
sub_dda24:
	sub	sp, sp, #96
	stp	d9, d8, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x23, #3452928
	ldr	x0, [x23, #2568]
	adrp	x8, #3428352
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3428352
	ldr	x20, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3170304  // str "feature.avatarShape"
	add	x2, x2, #3168
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3493888
	strb	w0, [x8, #2136]
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3428352
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3170304  // str "avatar.shape"
	add	x2, x2, #3200
	bl	imp_objc_msgSend
	adrp	x8, #3493888
	str	x0, [x8, #2144]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3493888
	mov	w9, #1
	strb	w9, [x8, #2137]
	ldr	x0, [x23, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #3170304  // str "avatar.banners"
	add	x2, x2, #3328
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3493888
	strb	w0, [x8, #2138]
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #3170304  // str "avatar.spin"
	add	x2, x2, #2624
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3493888
	strb	w0, [x8, #2139]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3452928
	ldr	x0, [x8, #2928]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3444736
	ldr	x1, [x8, #184]  // sel anyFrames
	bl	imp_objc_msgSend
	adrp	x8, #3493888
	strb	w0, [x8, #2096]
	mov	x0, x20
	bl	imp_objc_release
Lddb7c:
	ldr	x0, [x23, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3428352
	ldr	x21, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3170304  // str "avatar.spinSpeed"
	add	x2, x2, #2720
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3432448
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, #30.00000000
	fcmp	d8, d0
	fmov	d0, #1.00000000
	fccmp	d8, d0, #8, ls
	fmov	d0, #8.00000000
	fcsel	d0, d8, d0, ge
	adrp	x8, #3473408
	str	d0, [x8, #2272]
	str	wzr, [sp, #12]
	ldr	x0, [x23, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #3170304  // str "avatar.borderColor"
	add	x2, x2, #3264
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3452928
	ldr	x0, [x8, #2632]
	adrp	x8, #3428352
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3428352
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lddc70
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, #0
Lddc70:
	adrp	x8, #3428352
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #6
	b.ne	Lddd18
	adrp	x8, #3452928
	ldr	x0, [x8, #3448]
	adrp	x8, #3436544
	ldr	x1, [x8, #576]  // sel scannerWithString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3436544
	ldr	x1, [x8, #584]  // sel scanHexInt:
	add	x2, sp, #12
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3452928
	ldr	x0, [x8, #2696]
	cbz	w21, Lddd20
	ldr	w8, [sp, #12]
	ubfx	w9, w8, #16, #8
	ucvtf	d0, w9
	adrp	x9, #1585152
	ldr	d2, [x9, #3168]
	fdiv	d0, d0, d2
	ubfx	w9, w8, #8, #8
	ucvtf	d1, w9
	fdiv	d1, d1, d2
	and	w8, w8, #0xff
	ucvtf	d3, w8
	adrp	x8, #3432448
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	fdiv	d2, d3, d2
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	b	Lddd2c
Lddd18:
	adrp	x8, #3452928
	ldr	x0, [x8, #2696]
Lddd20:
	adrp	x8, #3428352
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
Lddd2c:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #3493888
	ldr	x8, [x9, #2152]
	str	x0, [x9, #2152]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #96
	ret
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lddb7c

// @function ddd78   
sub_ddd78:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	adrp	x8, #3076096
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x24, #3493888
	ldr	x0, [x24, #2064]
	adrp	x8, #3432448
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3428352
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ldde70
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, #3444736
Ldde04:
	mov	x27, #0
	ldr	x22, [x26, #352]
Ldde0c:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	Ldde24
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Ldde24:
	ldr	x8, [sp, #8]
	ldr	x23, [x8, x27, lsl #3]
	fmov	d0, xzr
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	sub_d88e8
	add	x27, x27, #1
	cmp	x27, x21
	b.lo	Ldde0c
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, Ldde04
Ldde70:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x24, #2064]
	adrp	x8, #3428352
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbnz	x0, Lddeac
	adrp	x19, #3493888
	ldr	x0, [x19, #2072]
	adrp	x8, #3432448
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2072]
	str	xzr, [x19, #2072]
	bl	imp_objc_release
Lddeac:
	ldur	x8, [x29, #-88]
	adrp	x9, #3076096
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lddee4
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
Lddee4:
	bl	imp___stack_chk_fail

// @function ddee8   
sub_ddee8:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #624
	adrp	x8, #3076096
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	adrp	x8, #3493888
	ldr	x0, [x8, #2160]
	adrp	x8, #3432448
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3428352
	ldr	x19, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #160
	sub	x3, x29, #224
	str	x0, [sp, #24]
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lde0b4
	mov	x21, x0
	ldr	x8, [sp, #176]
	adrp	x23, #3493888
	ldr	x20, [x8]
	adrp	x28, #3493888
Lddf78:
	mov	x22, #0
	adrp	x8, #3428352
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #8]
Lddf90:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	Lddfa8
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
Lddfa8:
	ldr	x8, [sp, #168]
	ldr	x24, [x8, x22, lsl #3]
	adrp	x8, #3473408
	ldr	x1, [x8, #2280]
	mov	x0, x24
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	adrp	x8, #3473408
	ldr	x1, [x8, #2288]
	mov	x0, x24
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	imp_objc_release
	mov	w25, #0
	ldrb	w9, [x23, #2136]
	ldr	x8, [x28, #2144]
	cmp	x8, #0
	cset	w8, ne
	cbz	w9, Lde02c
	adrp	x9, #3489792
	ldrb	w9, [x9, #2137]
	eor	w9, w9, #0x1
	orr	w8, w8, w9
	tbz	w8, #0, Lde02c
	adrp	x8, #3489792
	ldrb	w8, [x8, #2138]
	cbz	w8, Lde068
	mov	w25, #1
Lde02c:
	cbz	x26, Lde078
Lde030:
	mov	x0, x24
	mov	x1, x25
	bl	sub_de3cc
	cbnz	x27, Lde07c
	adrp	x8, #3448832
	ldr	x0, [x8, #2648]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	cbnz	w0, Lde07c
	b	Lde088
Lde068:
	mov	x0, x24
	bl	sub_de2c0
	eor	w25, w0, #0x1
	cbnz	x26, Lde030
Lde078:
	cbz	x27, Lde088
Lde07c:
	mov	x0, x24
	mov	x1, x25
	bl	sub_de83c
Lde088:
	add	x22, x22, #1
	cmp	x22, x21
	b.lo	Lddf90
	add	x2, sp, #160
	sub	x3, x29, #224
	ldr	x0, [sp, #24]
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, Lddf78
Lde0b4:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	adrp	x8, #3448832
	ldr	x0, [x8, #2992]
	adrp	x8, #3428352
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3428352
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	add	x2, sp, #96
	add	x3, sp, #352
	str	x20, [sp, #24]
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lde27c
	mov	x24, x0
	ldr	x8, [sp, #112]
	ldr	x21, [x8]
	adrp	x27, #3448832
Lde138:
	mov	x20, #0
	adrp	x8, #3424256
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #2936]
	adrp	x8, #3428352
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x23, [sp, #8]
Lde158:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	Lde170
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
Lde170:
	ldr	x8, [sp, #104]
	ldr	x25, [x8, x20, lsl #3]
	ldr	x0, [x27, #3000]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, Lde250
	mov	x23, x22
	mov	x22, x24
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	mov	x0, x25
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #32
	add	x3, sp, #224
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lde23c
	mov	x26, x0
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
Lde1e8:
	mov	x24, #0
Lde1ec:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	Lde204
	mov	x0, x25
	bl	imp_objc_enumerationMutation
Lde204:
	ldr	x8, [sp, #40]
	ldr	x0, [x8, x24, lsl #3]
	bl	sub_debcc
	add	x24, x24, #1
	cmp	x24, x26
	b.lo	Lde1ec
	add	x2, sp, #32
	add	x3, sp, #224
	mov	x0, x25
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, Lde1e8
Lde23c:
	mov	x0, x25
	bl	imp_objc_release
	mov	x24, x22
	mov	x22, x23
	ldr	x23, [sp, #16]
Lde250:
	add	x20, x20, #1
	cmp	x20, x24
	b.lo	Lde158
	add	x2, sp, #96
	add	x3, sp, #352
	ldr	x0, [sp, #24]
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, Lde138
Lde27c:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3072000
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lde2bc
	add	sp, sp, #624
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
Lde2bc:
	bl	imp___stack_chk_fail

// @function de2c0   
sub_de2c0:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3489792
	ldr	x8, [x8, #2824]
	cmn	x8, #1
	b.ne	Lde394
	cbz	x19, Lde3ac
Lde2f4:
	mov	w24, #0
	adrp	x8, #3424256
	ldr	x20, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #3428352
	ldr	x21, [x8, #1408]  // sel superview
	adrp	x25, #3489792
	adrp	x26, #3489792
Lde310:
	ldr	x2, [x25, #2808]
	cbz	x2, Lde328
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lde380
Lde328:
	ldr	x2, [x26, #2816]
	cbz	x2, Lde340
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lde380
Lde340:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	w22, #0
	cbz	x23, Lde388
	add	w8, w24, #1
	mov	x19, x23
	cmp	w24, #9
	mov	x24, x8
	b.lo	Lde310
	b	Lde388
Lde380:
	mov	w22, #1
	mov	x23, x19
Lde388:
	mov	x0, x23
	bl	imp_objc_release
	b	Lde3b0
Lde394:
	adrp	x0, #3489792
	add	x0, x0, #2824
	adrp	x1, #3145728
	add	x1, x1, #1848
	bl	imp_dispatch_once
	cbnz	x19, Lde2f4
Lde3ac:
	mov	w22, #0
Lde3b0:
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function de3cc   
sub_de3cc:
	stp	d11, d10, [sp, #-112]!
	stp	d9, d8, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x22, #3469312
	ldr	x1, [x22, #2280]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	tbz	w21, #0, Lde454
	adrp	x8, #3424256
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	fmov	d0, #4.00000000
	fcmp	d2, d0
	fccmp	d3, d0, #8, pl
	b.mi	Lde810
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	cbz	x20, Lde5b0
	adrp	x8, #3424256
	ldr	x21, [x8, #2984]  // sel layer
	b	Lde678
Lde454:
	cbz	x20, Lde810
	ldr	x1, [x22, #2280]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3424256
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3428352
	ldr	x1, [x8, #4040]  // sel mask
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, x20
	b.ne	Lde4e8
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3428352
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
Lde4e8:
	adrp	x25, #3469312
	ldr	x1, [x25, #2360]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Lde594
	adrp	x8, #3428352
	ldr	x23, [x8, #648]  // sel doubleValue
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3424256
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	cset	w23, gt
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3432448
	ldr	x1, [x8, #1752]  // sel setMasksToBounds:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
Lde594:
	ldr	x1, [x25, #2360]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	b	Lde80c
Lde5b0:
	adrp	x8, #3448832
	ldr	x0, [x8, #3376]
	adrp	x8, #3424256
	ldr	x21, [x8, #2984]  // sel layer
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3424256
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #3231744  // str "cld.mask"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
	ldr	x1, [x22, #2280]
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3469312
	ldr	x22, [x8, #2360]
	adrp	x8, #3448832
	ldr	x23, [x8, #2576]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3432448
	ldr	x1, [x8, #1080]  // sel cornerRadius
	bl	imp_objc_msgSend
	adrp	x8, #3424256
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x23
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
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	sub_e9cb0
Lde678:
	adrp	x23, #3448832
	ldr	x0, [x23, #2856]
	adrp	x8, #3428352
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2856]
	adrp	x8, #3428352
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3424256
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x20
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	sub_e7ef8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #3428352
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3428352
	ldr	x1, [x8, #4056]  // sel setPath:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3436544
	ldr	x1, [x8, #2512]  // sel borderWidth
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	fcmp	d8, #0.0
	b.le	Lde774
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3424256
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
Lde774:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3432448
	ldr	x1, [x8, #1752]  // sel setMasksToBounds:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3428352
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x23, #2856]
	adrp	x8, #3428352
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	sub_e9d38
	mov	x0, x21
Lde80c:
	bl	imp_objc_release
Lde810:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #112
	b	imp_objc_release

// @function de83c   
sub_de83c:
	stp	d13, d12, [sp, #-128]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #3469312
	ldr	x1, [x24, #2288]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	w21, Lde8d0
	adrp	x8, #3424256
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #1581056
	ldr	d8, [x8, #1944]
	fcmp	d2, d8
	b.gt	Lde8d0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fcmp	d3, d8
	b.gt	Lde8d0
	adrp	x8, #3489792
	ldrb	w8, [x8, #2137]
	cmp	w8, #1
	b.ne	Lde924
Lde8d0:
	adrp	x8, #3432448
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x1, [x24, #2288]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Lde8f4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #128
	b	imp_objc_release
Lde924:
	adrp	x25, #3424256
	cbz	x20, Lde938
	adrp	x8, #3424256
	ldr	x22, [x8, #2984]  // sel layer
	b	Lde9cc
Lde938:
	adrp	x8, #3448832
	ldr	x0, [x8, #3376]
	adrp	x8, #3424256
	ldr	x22, [x8, #2984]  // sel layer
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3424256
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #3231744  // str "cld.border"
	add	x2, x2, #3200
	bl	imp_objc_msgSend
	adrp	x8, #3448832
	ldr	x0, [x8, #2696]
	adrp	x8, #3424256
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	ldr	x1, [x25, #3136]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3432448
	ldr	x1, [x8, #824]  // sel setFillColor:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x1, [x24, #2288]
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Lde9cc:
	adrp	x8, #3432448
	ldr	x1, [x8, #208]  // sel superlayer
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cmp	x23, x24
	b.eq	Ldea44
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3428352
	ldr	x1, [x8]  // sel addSublayer:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
Ldea44:
	mov	x0, x19
	bl	sub_e9cb0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #1875968
	ldr	d0, [x8, #2664]
	fmul	d0, d2, d0
	fmov	d1, #3.00000000
	fmin	d0, d0, d1
	fmov	d1, #1.00000000
	fmaxnm	d12, d0, d1
	adrp	x22, #3448832
	ldr	x0, [x22, #2856]
	adrp	x8, #3428352
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2856]
	adrp	x8, #3428352
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3424256
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x20
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	sub_e7ef8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3428352
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3428352
	ldr	x1, [x8, #4056]  // sel setPath:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	fadd	d0, d12, d12
	adrp	x8, #3428352
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3489792
	ldr	x21, [x8, #2152]
	cbz	x21, Ldeb40
	mov	w23, #0
	b	Ldeb64
Ldeb40:
	adrp	x8, #3448832
	ldr	x0, [x8, #2696]
	adrp	x8, #3424256
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w23, #1
Ldeb64:
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	ldr	x1, [x25, #3136]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3432448
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w23, Ldeb94
	mov	x0, x21
	bl	imp_objc_release
Ldeb94:
	adrp	x8, #3428352
	ldr	x1, [x8, #240]  // sel setZPosition:
	adrp	x8, #1581056
	ldr	d0, [x8, #2344]
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2856]
	adrp	x8, #3428352
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, #0
	bl	sub_e9d38
	b	Lde8f4

// @function debcc   
sub_debcc:
	sub	sp, sp, #288
	stp	x28, x27, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	adrp	x8, #3072000
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3432448
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3428352
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3424256
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ldecb4
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
Ldec60:
	mov	x24, #0
Ldec64:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Ldec7c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
Ldec7c:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x24, lsl #3]
	bl	sub_debcc
	add	x24, x24, #1
	cmp	x24, x22
	b.lo	Ldec64
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, Ldec60
Ldecb4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #3072000
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ldecf8
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #288
	ret
Ldecf8:
	bl	imp___stack_chk_fail

// @function decfc   
sub_decfc:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	adrp	x8, #3072000
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	sub_dda24
	adrp	x8, #3448832
	ldr	x0, [x8, #2616]
	adrp	x8, #3424256
	ldr	x1, [x8, #2888]  // sel defaultCenter
	mov	x21, x1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3137536
	nop
	ldr	x19, [x8, #160]
	adrp	x8, #3448832
	ldr	x0, [x8, #2984]
	adrp	x8, #3428352
	ldr	x22, [x8, #848]  // sel mainQueue
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3424256
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #3145728
	add	x5, x5, #1128
	mov	x0, x24
	mov	x23, x1
	str	x19, [sp, #8]
	mov	x2, x19
	mov	x3, #0
	mov	x4, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	adrp	x8, #3072000
	ldr	x8, [x8, #584]
	adrp	x9, #3072000
	ldr	x9, [x9, #576]
	ldr	x8, [x8]
	ldr	x9, [x9]
	stp	x8, x9, [sp, #104]
	adrp	x8, #3072000
	ldr	x8, [x8, #568]
	ldr	x8, [x8]
	str	x8, [sp, #120]
	adrp	x8, #3448832
	ldr	x0, [x8, #2592]
	adrp	x8, #3424256
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #104
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3424256
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #128
	stp	x1, x0, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ldef10
	mov	x26, x0
	ldr	x8, [sp, #48]
	ldr	x24, [x8]
	adrp	x25, #3145728
	add	x25, x25, #1160
Ldee58:
	mov	x19, #0
Ldee5c:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Ldee74
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
Ldee74:
	ldr	x8, [sp, #40]
	ldr	x27, [x8, x19, lsl #3]
	adrp	x8, #3448832
	ldr	x0, [x8, #2616]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3448832
	ldr	x0, [x8, #2984]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x28
	mov	x1, x23
	mov	x2, x27
	mov	x3, #0
	mov	x4, x20
	mov	x5, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x26
	b.lo	Ldee5c
	add	x2, sp, #32
	add	x3, sp, #128
	ldp	x1, x0, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, Ldee58
Ldef10:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	adrp	x19, #3448832
	ldr	x0, [x19, #2616]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3448832
	ldr	x0, [x8, #2984]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #3190784  // str "CLDSocialChanged"
	add	x2, x2, #3232
	adrp	x5, #3145728
	add	x5, x5, #1192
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
	ldr	x0, [x19, #2616]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x5, #3145728
	add	x5, x5, #1224
	mov	x1, x23
	ldr	x2, [sp, #8]
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3072000
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ldf008
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
Ldf008:
	bl	imp___stack_chk_fail

// @function df00c   
sub_df00c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3444736
	ldr	x0, [x8, #2568]
	adrp	x8, #3420160
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3420160
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3162112  // str "avatar.hideThoughts"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	tbz	w20, #0, Ldf068
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
Ldf068:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_d85b0

// @function df074   
sub_df074:
	adrp	x8, #3485696
	ldrb	w8, [x8, #2096]
	cbz	w8, Ldf084
	b	sub_ddd78
Ldf084:
	ret

// @function df088   
sub_df088:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #672
	adrp	x8, #3067904
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3444736
	ldr	x0, [x8, #2784]
	adrp	x8, #3420160
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	adrp	x8, #3444736
	ldr	x0, [x8, #2568]
	adrp	x8, #3420160
	ldr	x23, [x8, #2720]  // sel shared
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3420160
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3227648  // str "social.meCache"
	add	x2, x2, #2176
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3444736
	ldr	x0, [x8, #2584]
	adrp	x8, #3420160
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3420160
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	str	x20, [sp, #64]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x21, #3420160
	cbz	w0, Ldf34c
	str	x23, [sp, #16]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	adrp	x8, #3424256
	ldr	x1, [x8, #3728]  // sel allKeys
	ldr	x0, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3424256
	ldr	x2, [x8, #504]  // sel compare:
	adrp	x8, #3432448
	ldr	x1, [x8, #2040]  // sel sortedArrayUsingSelector:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x1, [x21, #2776]
	add	x2, sp, #208
	sub	x3, x29, #224
	str	x20, [sp, #56]
	mov	x0, x20
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ldf33c
	mov	x26, x0
	ldr	x8, [sp, #224]
	ldr	x24, [x8]
Ldf1e4:
	mov	x21, #0
	adrp	x8, #3424256
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #3420160
	ldr	x25, [x8, #2824]  // sel integerValue
	nop
	ldr	x19, [x8, #2832]
	adrp	x8, #3424256
	ldr	x9, [x8, #352]  // sel stringWithFormat:
	adrp	x8, #3420160
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #40]
Ldf214:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Ldf22c
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
Ldf22c:
	ldr	x8, [sp, #216]
	ldr	x28, [x8, x21, lsl #3]
	ldr	x0, [sp, #64]
	mov	x1, x23
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3444736
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, Ldf298
	mov	x0, x20
	mov	x1, x23
	adrp	x2, #3227648  // str "frame"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	b	Ldf29c
Ldf298:
	mov	x27, #0
Ldf29c:
	mov	x0, x27
	mov	x1, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, Ldf300
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	Ldf300
	adrp	x8, #3444736
	ldr	x0, [x8, #2632]
	stp	x28, x27, [sp]
	ldr	x1, [sp, #48]
	adrp	x2, #3227648  // str "%@=%@"
	add	x2, x2, #2240
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldp	x0, x1, [sp, #32]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
Ldf300:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, x26
	b.lo	Ldf214
	add	x2, sp, #208
	sub	x3, x29, #224
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, Ldf1e4
Ldf33c:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	adrp	x21, #3420160
	ldr	x23, [sp, #16]
Ldf34c:
	adrp	x8, #3444736
	ldr	x0, [x8, #2928]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3436544
	ldr	x1, [x8, #184]  // sel anyFrames
	bl	imp_objc_msgSend
	adrp	x20, #3485696
	strb	w0, [x20, #2096]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3227648  // str "frames"
	add	x8, x8, #2272
	ldrb	w9, [x20, #2096]
	adrp	x10, #3207168  // str "none"
	add	x10, x10, #1120
	cmp	w9, #0
	csel	x2, x10, x8, eq
	adrp	x8, #3420160
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x19, [sp, #32]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3420160
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #3223552  // str ","
	add	x2, x2, #352
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3485696
	ldr	x8, [x8, #2168]
	adrp	x9, #3162112  // str ""
	add	x9, x9, #2368
	cmp	x8, #0
	csel	x2, x9, x8, eq
	adrp	x8, #3420160
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ldf5c8
	str	x20, [sp, #40]
	adrp	x0, #3485696
	add	x0, x0, #2168
	mov	x1, x19
	bl	imp_objc_storeStrong
	bl	sub_ddd78
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	adrp	x8, #3444736
	ldr	x0, [x8, #2992]
	adrp	x8, #3424256
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3424256
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x25, [x21, #2776]
	add	x2, sp, #144
	add	x3, sp, #400
	str	x20, [sp, #56]
	mov	x0, x20
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ldf5bc
	mov	x26, x0
	ldr	x8, [sp, #160]
	ldr	x28, [x8]
	adrp	x19, #3444736
Ldf49c:
	mov	x21, #0
	adrp	x8, #3424256
	ldr	x8, [x8, #960]  // sel windows
	str	x8, [sp, #48]
Ldf4ac:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	Ldf4c4
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
Ldf4c4:
	ldr	x8, [sp, #152]
	ldr	x20, [x8, x21, lsl #3]
	ldr	x0, [x19, #3000]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, Ldf590
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	mov	x0, x20
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #80
	add	x3, sp, #272
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ldf588
	mov	x27, x0
	ldr	x8, [sp, #96]
	ldr	x24, [x8]
Ldf534:
	mov	x23, #0
Ldf538:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Ldf550
	mov	x0, x20
	bl	imp_objc_enumerationMutation
Ldf550:
	ldr	x8, [sp, #88]
	ldr	x0, [x8, x23, lsl #3]
	bl	sub_debcc
	add	x23, x23, #1
	cmp	x23, x27
	b.lo	Ldf538
	add	x2, sp, #80
	add	x3, sp, #272
	mov	x0, x20
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, Ldf534
Ldf588:
	mov	x0, x20
	bl	imp_objc_release
Ldf590:
	add	x21, x21, #1
	cmp	x21, x26
	b.lo	Ldf4ac
	add	x2, sp, #144
	add	x3, sp, #400
	ldr	x0, [sp, #56]
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, Ldf49c
Ldf5bc:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x20, [sp, #40]
Ldf5c8:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3067904
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ldf618
	add	sp, sp, #672
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
Ldf618:
	bl	imp___stack_chk_fail

// @function df61c   
sub_df61c:
	b	sub_dd900

// @function df620   
sub_df620:
	cbz	x0, Ldf668
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x8, x0
	adrp	x0, #3469312
	add	x0, x0, #392
	ldr	x9, [x0]
	blr	x9
	mov	x19, x0
	str	x1, [x0]
	mov	x0, x8
	mov	x1, #0
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x19]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
Ldf668:
	ret

// @function df66c   
sub_df66c:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3444736
	ldr	x0, [x8, #2632]
	adrp	x8, #3420160
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3420160
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Ldf6bc
	mov	x0, x19
	bl	imp_objc_retain
	b	Ldf6f0
Ldf6bc:
	adrp	x8, #3424256
	ldr	x20, [x8, #936]  // sel stringValue
	adrp	x8, #3420160
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, Ldf6f8
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
Ldf6f0:
	mov	x20, x0
	b	Ldf6fc
Ldf6f8:
	mov	x20, #0
Ldf6fc:
	adrp	x8, #3420160
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, Ldf760
	adrp	x8, #3067904
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1576960
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #88
	nop
	adrp	x9, #3067904
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x0, #3067904
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
Ldf760:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function df780   
sub_df780:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x20, [x0, #32]
	adrp	x8, #3444736
	ldr	x0, [x8, #2928]
	adrp	x8, #3420160
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3424256
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x23, #3162112  // str ""
	add	x23, x23, #2368
	cmp	x0, #0
	csel	x2, x23, x0, eq
	adrp	x8, #3420160
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3485696
	ldr	w9, [x8, #2176]
	add	w10, w9, #1
	str	w10, [x8, #2176]
	cmp	w9, #5
	b.gt	Ldf858
	adrp	x8, #3444736
	ldr	x0, [x8, #2560]
	ldr	x8, [x19, #32]
	adrp	x9, #3227648  // str " (\u044d\u0442\u043e \u0442\u044b \u2014 \u043d\u0435 \u0430\u0432\u0442\u043e\u0440, \u043f\u0440\u043e\u043f\u0443\u0441\u043a)"
	add	x9, x9, #2336
	cmp	w20, #0
	csel	x9, x9, x23, ne
	adrp	x10, #3420160
	ldr	x1, [x10, #2712]  // sel log:
	stp	x8, x9, [sp]
	adrp	x2, #3227648  // str "story ring: story viewed, uid %@%@"
	add	x2, x2, #2304
	bl	imp_objc_msgSend
Ldf858:
	tbz	w20, #0, Ldf874
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret
Ldf874:
	bl	sub_df964
	adrp	x8, #3444736
	ldr	x20, [x8, #2576]
	bl	imp_CFAbsoluteTimeGetCurrent
	adrp	x8, #3420160
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x21, #3485696
	ldr	x0, [x21, #2184]
	ldr	x3, [x19, #32]
	adrp	x8, #3424256
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3444736
	ldr	x0, [x8, #2904]
	bl	imp_objc_alloc
	adrp	x8, #3428352
	ldr	x1, [x8, #272]  // sel initWithSuiteName:
	adrp	x2, #3178496  // str "com.claudetok.ios.settings"
	add	x2, x2, #3712
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x0, [x21, #2184]
	adrp	x8, #3420160
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3420160
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3227648  // str "story.watched"
	add	x3, x3, #2368
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	bl	sub_dfbec
	mov	x0, #0
	mov	w1, #51712
	movk	w1, #15258, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #3067904
	ldr	x1, [x1, #808]
	adrp	x2, #3141632
	add	x2, x2, #1256
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_dispatch_after

// @function df964   
sub_df964:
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
	adrp	x8, #3067904
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x19, #3485696
	ldr	x8, [x19, #2184]
	cbnz	x8, Ldfba8
	adrp	x8, #3444736
	ldr	x0, [x8, #2912]
	adrp	x8, #3424256
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #2184]
	str	x0, [x19, #2184]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3444736
	ldr	x0, [x8, #2904]
	bl	imp_objc_alloc
	adrp	x8, #3428352
	ldr	x1, [x8, #272]  // sel initWithSuiteName:
	adrp	x2, #3178496  // str "com.claudetok.ios.settings"
	add	x2, x2, #3712
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3424256
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	adrp	x2, #3227648  // str "story.seen"
	add	x2, x2, #4000
	bl	imp_objc_msgSend
	adrp	x8, #3420160
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3227648  // str "story.watched"
	add	x2, x2, #2368
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_CFAbsoluteTimeGetCurrent
	mov	v8.16b, v0.16b
	adrp	x8, #3444736
	ldr	x0, [x8, #2584]
	adrp	x8, #3420160
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3420160
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, Ldfb98
	stp	x21, x20, [sp, #8]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3420160
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ldfb8c
	mov	x23, x0
	ldr	x8, [sp, #48]
	ldr	x20, [x8]
	adrp	x8, #1576960
	ldr	d9, [x8, #1816]
Ldfab4:
	mov	x22, #0
	adrp	x8, #3424256
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	nop
	ldr	x25, [x8, #648]
	nop
	ldr	x26, [x8, #656]
Ldfad0:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	Ldfae8
	mov	x0, x21
	bl	imp_objc_enumerationMutation
Ldfae8:
	ldr	x8, [sp, #40]
	ldr	x27, [x8, x22, lsl #3]
	mov	x0, x21
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	fsub	d10, d8, d0
	mov	x0, x28
	bl	imp_objc_release
	fcmp	d10, d9
	b.pl	Ldfb60
	mov	x0, x21
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [x19, #2184]
	mov	x1, x26
	mov	x2, x28
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
Ldfb60:
	add	x22, x22, #1
	cmp	x22, x23
	b.lo	Ldfad0
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x21
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, Ldfab4
Ldfb8c:
	mov	x0, x21
	bl	imp_objc_release
	ldp	x21, x20, [sp, #8]
Ldfb98:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
Ldfba8:
	ldur	x8, [x29, #-128]
	adrp	x9, #3067904
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ldfbe8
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
Ldfbe8:
	bl	imp___stack_chk_fail

// @function dfbec   
sub_dfbec:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #720
	adrp	x8, #3067904
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x0, #3227648  // str "TTKStoryBorderView"
	add	x0, x0, #4032
	bl	imp_NSClassFromString
	cbz	x0, Ldffe4
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	adrp	x8, #3444736
	ldr	x0, [x8, #2992]
	adrp	x8, #3424256
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3424256
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3420160
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #256
	sub	x3, x29, #224
	str	x21, [sp, #16]
	mov	x0, x21
	str	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ldffdc
	ldr	x8, [sp, #272]
	ldr	x21, [x8]
	adrp	x22, #3444736
	str	x21, [sp]
Ldfcb4:
	mov	x20, #0
	adrp	x8, #3420160
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #2936]
	adrp	x8, #3424256
	ldr	x8, [x8, #960]  // sel windows
	str	x8, [sp, #8]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x8, x9, [sp, #32]
Ldfce0:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	Ldfcf8
	ldr	x0, [sp, #16]
	bl	imp_objc_enumerationMutation
Ldfcf8:
	ldr	x8, [sp, #264]
	mov	x24, x20
	ldr	x20, [x8, x20, lsl #3]
	ldr	x0, [x22, #3000]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, Ldffac
	str	x24, [sp, #24]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	mov	x0, x20
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #192
	add	x3, sp, #448
	str	x0, [sp, #48]
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ldff98
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	str	x8, [sp, #56]
Ldfd70:
	mov	x20, #0
	adrp	x8, #3424256
	ldr	x9, [x8, #1440]  // sel arrayWithObject:
	adrp	x8, #3420160
	ldr	x8, [x8, #3520]  // sel count
	str	x8, [sp, #88]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x8, x9, [sp, #64]
Ldfd94:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	ldr	x9, [sp, #56]
	cmp	x8, x9
	b.eq	Ldfdb0
	ldr	x0, [sp, #48]
	bl	imp_objc_enumerationMutation
Ldfdb0:
	ldr	x8, [sp, #200]
	str	x20, [sp, #80]
	ldr	x2, [x8, x20, lsl #3]
	adrp	x8, #3444736
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w20, #0
	adrp	x8, #3420160
	ldr	x8, [x8, #3920]  // sel array
	str	x8, [sp, #96]
Ldfde8:
	mov	x0, x22
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	cbz	x0, Ldff60
	str	w20, [sp, #108]
	adrp	x8, #3444736
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #128
	add	x3, sp, #320
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ldff34
	ldr	x8, [sp, #144]
	ldr	x28, [x8]
Ldfe50:
	mov	x21, #0
	adrp	x8, #3424256
	ldr	x22, [x8, #1464]  // sel isHidden
	nop
	ldr	x25, [x8, #1304]
	nop
	ldr	x26, [x8, #1504]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
Ldfe74:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	Ldfe8c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
Ldfe8c:
	ldr	x8, [sp, #136]
	ldr	x27, [x8, x21, lsl #3]
	mov	x0, x27
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, Ldfeb4
	mov	x0, x27
	bl	sub_e03f8
	b	Ldfef4
Ldfeb4:
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ldfef4
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [sp, #120]
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
Ldfef4:
	add	x21, x21, #1
	cmp	x20, x21
	b.ne	Ldfe74
	b	Ldff18
	cmp	w1, #1
	b.ne	Le001c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Ldfef4
Ldff18:
	add	x2, sp, #128
	add	x3, sp, #320
	mov	x0, x24
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Ldfe50
Ldff34:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	w20, [sp, #108]
	add	w20, w20, #1
	ldr	x0, [sp, #120]
	mov	x22, x0
	cmp	w20, #40
	b.ne	Ldfde8
	b	Ldff64
Ldff60:
	mov	x0, x22
Ldff64:
	bl	imp_objc_release
	ldr	x20, [sp, #80]
	add	x20, x20, #1
	ldr	x8, [sp, #64]
	cmp	x20, x8
	b.ne	Ldfd94
	add	x2, sp, #192
	add	x3, sp, #448
	ldr	x0, [sp, #48]
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Ldfd70
Ldff98:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x21, [sp]
	adrp	x22, #3444736
	ldr	x24, [sp, #24]
Ldffac:
	add	x24, x24, #1
	ldr	x8, [sp, #32]
	cmp	x24, x8
	mov	x20, x24
	b.ne	Ldfce0
	add	x2, sp, #256
	sub	x3, x29, #224
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Ldfcb4
Ldffdc:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
Ldffe4:
	ldur	x8, [x29, #-96]
	adrp	x9, #3067904
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Le0024
	add	sp, sp, #720
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
Le001c:
	bl	imp__Unwind_Resume
	brk	#0x1
Le0024:
	bl	imp___stack_chk_fail
