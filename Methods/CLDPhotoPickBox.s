// @function 1d04a0 CLDPhotoPickBox -picker:didFinishPicking: v32@0:8@16@24
CLDPhotoPickBox_picker_didFinishPicking__1d04a0:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x3
	mov	x21, x2
	mov	x19, x0
	adrp	x8, #2437120
	ldr	x22, [x8, #120]  // sel done
	mov	x0, x3
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	x0, x21
	mov	w2, #1
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2433024
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2445312
	ldr	x1, [x8, #1832]  // sel itemProvider
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L1d060c
	adrp	x22, #2457600
	ldr	x0, [x22, #2664]
	adrp	x8, #2433024
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #1840]  // sel canLoadObjectOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L1d060c
	ldr	x0, [x22, #2664]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2080768
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #589960
	str	d0, [sp, #16]
	adr	x8, #136
	nop
	adrp	x9, #2166784
	add	x9, x9, #2416
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #2445312
	ldr	x1, [x8, #1848]  // sel loadObjectOfClass:completionHandler:
	add	x3, sp, #8
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	b	L1d0620
L1d060c:
	cbz	x19, L1d0620
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, #0
	blr	x8
L1d0620:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function 1d0764 CLDPhotoPickBox -done @?16@0:8
CLDPhotoPickBox_done_1d0764:
	mov	w2, #8
	mov	w3, #0
	b	imp_objc_getProperty

// @function 1d0770 CLDPhotoPickBox -setDone: v24@0:8@?16
CLDPhotoPickBox_setDone__1d0770:
	mov	w3, #8
	b	imp_objc_setProperty_nonatomic_copy

// @function 1d0778 CLDPhotoPickBox -.cxx_destruct v16@0:8
CLDPhotoPickBox__cxx_destruct_1d0778:
	add	x0, x0, #8
	mov	x1, #0
	b	imp_objc_storeStrong
