// @function 10e714 CLDLiveBlur +layerClass #16@0:8
CLDLiveBlur_class_layerClass_10e714:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #2994176  // str "CABackdropLayer"
	add	x0, x0, #1216
	bl	imp_NSClassFromString
	cbnz	x0, L10e740
	adrp	x8, #3252224
	ldr	x0, [x8, #3496]
	adrp	x8, #3227648
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
L10e740:
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue

// @function 10e748 CLDLiveBlur -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDLiveBlur_initWithFrame__10e748:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #2875392
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #3256320
	ldr	x8, [x8, #1440]
	stp	x0, x8, [sp]
	adrp	x8, #3227648
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L10e9d4
	adrp	x8, #3231744
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x0, #2994176  // str "CABackdropLayer"
	add	x0, x0, #1216
	bl	imp_NSClassFromString
	mov	x23, x0
	adrp	x0, #2994176  // str "CAFilter"
	add	x0, x0, #1248
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #2994176  // str "filterWithType:"
	add	x0, x0, #1280
	bl	imp_NSSelectorFromString
	cbz	x23, L10e9d4
	cbz	x20, L10e9d4
	mov	x22, x0
	adrp	x8, #3227648
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3227648
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x2, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L10e9cc
	adrp	x8, #3227648
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w23, L10e9d4
	adrp	x2, #2994176  // str "gaussianBlur"
	add	x2, x2, #1312
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x26, #3252224
	ldr	x0, [x26, #2576]
	adrp	x8, #3227648
	ldr	x22, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1384448
	ldr	d0, [x8, #4056]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3235840
	ldr	x23, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #2994176  // str "inputRadius"
	add	x3, x3, #1344
	mov	x0, x20
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x26, #2576]
	adrp	x8, #3227648
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x3, #2994176  // str "inputNormalizeEdges"
	add	x3, x3, #1376
	mov	x0, x20
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	cbz	x20, L10e9c4
	str	x20, [sp, #16]
	adrp	x8, #3252224
	ldr	x0, [x8, #2592]
	adrp	x8, #3227648
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #16
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3235840
	ldr	x1, [x8, #968]  // sel setFilters:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x26, #2576]
	fmov	d0, #0.25000000
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x3, #2994176  // str "scale"
	add	x3, x3, #1408
	mov	x0, x21
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L10e9b4:
	adrp	x8, #3256320
	ldrsw	x8, [x8, #2984]
	mov	w9, #1
	strb	w9, [x19, x8]
L10e9c4:
	mov	x0, x20
	b	L10e9d0
L10e9cc:
	mov	x0, x24
L10e9d0:
	bl	imp_objc_release
L10e9d4:
	ldr	x8, [sp, #24]
	adrp	x9, #2875392
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10ea0c
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret
L10ea0c:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L10ea24
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L10e9b4
L10ea24:
	mov	w8, #1
	cmp	w1, w8
	b.ne	L10ea48
	bl	imp_objc_begin_catch
	adrp	x8, #3256320
	ldrsw	x8, [x8, #2984]
	strb	wzr, [x19, x8]
	bl	imp_objc_end_catch
	b	L10e9d4
L10ea48:
	bl	imp__Unwind_Resume
	brk	#0x1
