// @function 12d648 CLDUserStyle -badges @16@0:8
CLDUserStyle_badges_12d648:
	mov	w2, #24
	mov	w3, #0
	b	imp_objc_getProperty

// @function 12d654 CLDUserStyle -setBadges: v24@0:8@16
CLDUserStyle_setBadges__12d654:
	mov	w3, #24
	b	imp_objc_setProperty_nonatomic_copy

// @function 12d65c CLDUserStyle -badgeIDs @16@0:8
CLDUserStyle_badgeIDs_12d65c:
	mov	w2, #32
	mov	w3, #0
	b	imp_objc_getProperty

// @function 12d668 CLDUserStyle -setBadgeIDs: v24@0:8@16
CLDUserStyle_setBadgeIDs__12d668:
	mov	w3, #32
	b	imp_objc_setProperty_nonatomic_copy

// @function 12d6b0 CLDUserStyle -nickStops @16@0:8
CLDUserStyle_nickStops_12d6b0:
	mov	w2, #40
	mov	w3, #0
	b	imp_objc_getProperty

// @function 12d6bc CLDUserStyle -setNickStops: v24@0:8@16
CLDUserStyle_setNickStops__12d6bc:
	mov	w3, #40
	b	imp_objc_setProperty_nonatomic_copy

// @function 12d6cc CLDUserStyle -setNickFlow: v24@0:8d16
CLDUserStyle_setNickFlow__12d6cc:
	str	d0, [x0, #48]
	ret

// @function 12d6d4 CLDUserStyle -uid @16@0:8
CLDUserStyle_uid_12d6d4:
	mov	w2, #56
	mov	w3, #0
	b	imp_objc_getProperty

// @function 12d6e0 CLDUserStyle -setUid: v24@0:8@16
CLDUserStyle_setUid__12d6e0:
	mov	w3, #56
	b	imp_objc_setProperty_nonatomic_copy

// @function 12d6e8 CLDUserStyle -.cxx_destruct v16@0:8
CLDUserStyle__cxx_destruct_12d6e8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #56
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
