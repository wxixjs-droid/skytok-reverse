// @function 12d4f0 CLDBadgeDef -bid @16@0:8
CLDBadgeDef_bid_12d4f0:
	mov	w2, #24
	mov	w3, #0
	b	imp_objc_getProperty

// @function 12d4fc CLDBadgeDef -setBid: v24@0:8@16
CLDBadgeDef_setBid__12d4fc:
	mov	w3, #24
	b	imp_objc_setProperty_nonatomic_copy

// @function 12d504 CLDBadgeDef -title @16@0:8
CLDBadgeDef_title_12d504:
	mov	w2, #32
	mov	w3, #0
	b	imp_objc_getProperty

// @function 12d510 CLDBadgeDef -setTitle: v24@0:8@16
CLDBadgeDef_setTitle__12d510:
	mov	w3, #32
	b	imp_objc_setProperty_nonatomic_copy

// @function 12d518 CLDBadgeDef -desc @16@0:8
CLDBadgeDef_desc_12d518:
	mov	w2, #40
	mov	w3, #0
	b	imp_objc_getProperty

// @function 12d524 CLDBadgeDef -setDesc: v24@0:8@16
CLDBadgeDef_setDesc__12d524:
	mov	w3, #40
	b	imp_objc_setProperty_nonatomic_copy

// @function 12d52c CLDBadgeDef -symbol @16@0:8
CLDBadgeDef_symbol_12d52c:
	mov	w2, #48
	mov	w3, #0
	b	imp_objc_getProperty

// @function 12d538 CLDBadgeDef -setSymbol: v24@0:8@16
CLDBadgeDef_setSymbol__12d538:
	mov	w3, #48
	b	imp_objc_setProperty_nonatomic_copy

// @function 12d570 CLDBadgeDef -grantedBy @16@0:8
CLDBadgeDef_grantedBy_12d570:
	mov	w2, #56
	mov	w3, #0
	b	imp_objc_getProperty

// @function 12d57c CLDBadgeDef -setGrantedBy: v24@0:8@16
CLDBadgeDef_setGrantedBy__12d57c:
	mov	w3, #56
	b	imp_objc_setProperty_nonatomic_copy

// @function 12d598 CLDBadgeDef -imageURL @16@0:8
CLDBadgeDef_imageURL_12d598:
	mov	w2, #72
	mov	w3, #0
	b	imp_objc_getProperty

// @function 12d5a4 CLDBadgeDef -setImageURL: v24@0:8@16
CLDBadgeDef_setImageURL__12d5a4:
	mov	w3, #72
	b	imp_objc_setProperty_nonatomic_copy

// @function 12d5dc CLDBadgeDef -.cxx_destruct v16@0:8
CLDBadgeDef__cxx_destruct_12d5dc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #72
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #64
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #56
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #48
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #40
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #32
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #24
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
