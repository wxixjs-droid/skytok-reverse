// @function 16b464 CLDCue -setStart: v24@0:8d16
CLDCue_setStart__16b464:
	str	d0, [x0, #8]
	ret

// @function 16b474 CLDCue -setEnd: v24@0:8d16
CLDCue_setEnd__16b474:
	str	d0, [x0, #16]
	ret

// @function 16b47c CLDCue -text @16@0:8
CLDCue_text_16b47c:
	mov	w2, #24
	mov	w3, #0
	b	imp_objc_getProperty

// @function 16b488 CLDCue -setText: v24@0:8@16
CLDCue_setText__16b488:
	mov	w3, #24
	b	imp_objc_setProperty_nonatomic_copy

// @function 16b490 CLDCue -.cxx_destruct v16@0:8
CLDCue__cxx_destruct_16b490:
	add	x0, x0, #24
	mov	x1, #0
	b	imp_objc_storeStrong
