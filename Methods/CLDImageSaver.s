// @function bfe84 CLDImageSaver +save:done: v32@0:8@16@?24
CLDImageSaver_class_save_done__bfe84:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x0, x3
	mov	x19, x2
	adrp	x8, #3575808
	ldr	x20, [x8, #3952]
	adrp	x8, #3551232
	ldr	x21, [x8, #3184]  // sel new
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3559424
	ldr	x1, [x8, #2512]  // sel setDone:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x21, #3612672
	ldr	x0, [x21, #3912]
	cbnz	x0, Lbff24
	adrp	x8, #3575808
	ldr	x0, [x8, #3096]
	adrp	x8, #3555328
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, #3912]
	str	x0, [x21, #3912]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x21, #3912]
Lbff24:
	adrp	x8, #3551232
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3563520
	ldr	x2, [x8, #2576]  // sel image:didFinishSavingWithError:contextInfo:
	mov	x0, x19
	mov	x1, x20
	mov	x3, #0
	bl	imp_UIImageWriteToSavedPhotosAlbum
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function bff68 CLDImageSaver -image:didFinishSavingWithError:contextInfo: v40@0:8@16@24^v32
CLDImageSaver_image_didFinishSavingWithError_contextInfo__bff68:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x0, Lbffec
	adrp	x8, #3575808
	ldr	x22, [x8, #2560]
	adrp	x8, #3555328
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3354624  // str "photos: plain save failed too (%@)"
	add	x2, x2, #480
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
Lbffec:
	adrp	x8, #3555328
	ldr	x1, [x8, #120]  // sel done
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3608576
	ldr	x0, [x8, #3912]
	adrp	x8, #3551232
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	x22, Lc0038
	cmp	x20, #0
	cset	w1, eq
	ldr	x8, [x22, #16]
	mov	x0, x22
	blr	x8
Lc0038:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release

// @function c0064 CLDImageSaver -done @?16@0:8
CLDImageSaver_done_c0064:
	mov	w2, #8
	mov	w3, #0
	b	imp_objc_getProperty

// @function c0070 CLDImageSaver -setDone: v24@0:8@?16
CLDImageSaver_setDone__c0070:
	mov	w3, #8
	b	imp_objc_setProperty_nonatomic_copy

// @function c0078 CLDImageSaver -.cxx_destruct v16@0:8
CLDImageSaver__cxx_destruct_c0078:
	add	x0, x0, #8
	mov	x1, #0
	b	imp_objc_storeStrong
