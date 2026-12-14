// @function 18aa28 CLDStreakStickerCandidate -stickerID @16@0:8
CLDStreakStickerCandidate_stickerID_18aa28:
	mov	w2, #16
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18aa34 CLDStreakStickerCandidate -setStickerID: v24@0:8@16
CLDStreakStickerCandidate_setStickerID__18aa34:
	mov	w3, #16
	b	imp_objc_setProperty_nonatomic_copy

// @function 18aa3c CLDStreakStickerCandidate -packageID @16@0:8
CLDStreakStickerCandidate_packageID_18aa3c:
	mov	w2, #24
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18aa48 CLDStreakStickerCandidate -setPackageID: v24@0:8@16
CLDStreakStickerCandidate_setPackageID__18aa48:
	mov	w3, #24
	b	imp_objc_setProperty_nonatomic_copy

// @function 18aa50 CLDStreakStickerCandidate -resourceID @16@0:8
CLDStreakStickerCandidate_resourceID_18aa50:
	mov	w2, #32
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18aa5c CLDStreakStickerCandidate -setResourceID: v24@0:8@16
CLDStreakStickerCandidate_setResourceID__18aa5c:
	mov	w3, #32
	b	imp_objc_setProperty_nonatomic_copy

// @function 18aa64 CLDStreakStickerCandidate -displayName @16@0:8
CLDStreakStickerCandidate_displayName_18aa64:
	mov	w2, #40
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18aa70 CLDStreakStickerCandidate -setDisplayName: v24@0:8@16
CLDStreakStickerCandidate_setDisplayName__18aa70:
	mov	w3, #40
	b	imp_objc_setProperty_nonatomic_copy

// @function 18aa78 CLDStreakStickerCandidate -animateURL @16@0:8
CLDStreakStickerCandidate_animateURL_18aa78:
	mov	w2, #48
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18aa84 CLDStreakStickerCandidate -setAnimateURL: v24@0:8@16
CLDStreakStickerCandidate_setAnimateURL__18aa84:
	mov	w3, #48
	b	imp_objc_setProperty_nonatomic_copy

// @function 18aa8c CLDStreakStickerCandidate -staticURL @16@0:8
CLDStreakStickerCandidate_staticURL_18aa8c:
	mov	w2, #56
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18aa98 CLDStreakStickerCandidate -setStaticURL: v24@0:8@16
CLDStreakStickerCandidate_setStaticURL__18aa98:
	mov	w3, #56
	b	imp_objc_setProperty_nonatomic_copy

// @function 18aab8 CLDStreakStickerCandidate -setWidth: v24@0:8d16
CLDStreakStickerCandidate_setWidth__18aab8:
	str	d0, [x0, #72]
	ret

// @function 18aac8 CLDStreakStickerCandidate -setHeight: v24@0:8d16
CLDStreakStickerCandidate_setHeight__18aac8:
	str	d0, [x0, #80]
	ret

// @function 18ab04 CLDStreakStickerCandidate -.cxx_destruct v16@0:8
CLDStreakStickerCandidate__cxx_destruct_18ab04:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #88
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
	bl	imp_objc_storeStrong
	add	x0, x19, #16
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
