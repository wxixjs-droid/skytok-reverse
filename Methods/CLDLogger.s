// @function f288 CLDLogger +log_ @16@0:8
CLDLogger_class_log__f288:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4333568
	ldr	x8, [x8, #696]
	cmn	x8, #1
	b.ne	Lf2b0
Lf2a0:
	adrp	x8, #4333568
	ldr	x0, [x8, #688]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
Lf2b0:
	adrp	x0, #4333568
	add	x0, x0, #696
	adrp	x1, #3919872
	add	x1, x1, #2656
	bl	imp_dispatch_once
	b	Lf2a0

// @function f2fc CLDLogger +ring_ @16@0:8
CLDLogger_class_ring__f2fc:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4333568
	ldr	x8, [x8, #712]
	cmn	x8, #1
	b.ne	Lf324
Lf314:
	adrp	x8, #4333568
	ldr	x0, [x8, #704]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
Lf324:
	adrp	x0, #4333568
	add	x0, x0, #712
	adrp	x1, #3919872
	add	x1, x1, #2688
	bl	imp_dispatch_once
	b	Lf314

// @function f37c CLDLogger +stamp_ @16@0:8
CLDLogger_class_stamp__f37c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4333568
	ldr	x8, [x8, #728]
	cmn	x8, #1
	b.ne	Lf3a4
Lf394:
	adrp	x8, #4333568
	ldr	x0, [x8, #720]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
Lf3a4:
	adrp	x0, #4333568
	add	x0, x0, #728
	adrp	x1, #3919872
	add	x1, x1, #2720
	bl	imp_dispatch_once
	b	Lf394

// @function f410 CLDLogger +log: v24@0:8@16
CLDLogger_class_log__f410:
	sub	sp, sp, #144
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x22, x0
	adrp	x8, #3919872
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	add	x8, x29, #16
	str	x8, [sp, #24]
	adrp	x23, #4296704
	ldr	x0, [x23, #2632]
	bl	imp_objc_alloc
	ldr	x3, [sp, #24]
	adrp	x8, #4276224
	ldr	x1, [x8, #304]  // sel initWithFormat:arguments:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4276224
	ldr	x1, [x8, #312]  // sel log_
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w1, #0
	bl	imp_os_log_type_enabled
	cbz	w0, Lf4d4
	mov	w8, #258
	movk	w8, #2114, lsl #16
	str	w8, [sp, #32]
	stur	x20, [sp, #36]
	adr	x0, #-62640
	nop
	adrp	x3, #3903488
	add	x3, x3, #0
	add	x4, sp, #32
	mov	x1, x21
	mov	w2, #0
	mov	w5, #12
	bl	imp__os_log_impl
Lf4d4:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4276224
	ldr	x1, [x8, #320]  // sel ring_
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x21, x0
	bl	imp_objc_sync_enter
	ldr	x23, [x23, #2632]
	adrp	x8, #4276224
	ldr	x1, [x8, #328]  // sel stamp_
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4296704
	ldr	x0, [x8, #2872]
	adrp	x8, #4276224
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4276224
	ldr	x1, [x8, #344]  // sel stringFromDate:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4276224
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x0, x20, [sp]
	adrp	x2, #4018176  // str "%@ %@"
	add	x2, x2, #992
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4272128
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #4276224
	ldr	x1, [x8, #360]  // sel UTF8String
	bl	imp_objc_msgSend
	mov	x23, x0
	cbz	x0, Lf5f8
	mov	x0, x23
	bl	imp_strlen
	mov	x1, x0
	mov	x0, x23
	bl	sub_f6c4
	adrp	x0, #3334144
	add	x0, x0, #3606
	mov	w1, #1
	bl	sub_f6c4
Lf5f8:
	adrp	x8, #4272128
	ldr	x23, [x8, #3520]  // sel count
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #501
	b.lo	Lf638
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	sub	x3, x0, #500
	adrp	x8, #4276224
	ldr	x1, [x8, #368]  // sel removeObjectsInRange:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
Lf638:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_sync_exit
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	sub_11544
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #56]
	adrp	x9, #3919872
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lf6a4
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	add	sp, sp, #144
	ret
Lf6a4:
	bl	imp___stack_chk_fail
	b	Lf6ac
Lf6ac:
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_sync_exit
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f788 CLDLogger +dump @16@0:8
CLDLogger_class_dump_f788:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4276224
	ldr	x1, [x8, #320]  // sel ring_
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_sync_enter
	adrp	x8, #4272128
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #4018176  // str "\n"
	add	x2, x2, #1024
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_sync_exit
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_sync_exit
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function f818 CLDLogger +clear v16@0:8
CLDLogger_class_clear_f818:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4276224
	ldr	x1, [x8, #320]  // sel ring_
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_sync_enter
	adrp	x8, #4276224
	ldr	x1, [x8, #376]  // sel removeAllObjects
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_sync_exit
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_sync_exit
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1
