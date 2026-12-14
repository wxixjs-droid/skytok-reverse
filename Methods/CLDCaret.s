// @function ca720 CLDCaret -input @16@0:8
CLDCaret_input_ca720:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	add	x0, x0, #16
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function ca738 CLDCaret -setInput: v24@0:8@16
CLDCaret_setInput__ca738:
	mov	x1, x2
	add	x0, x0, #16
	b	imp_objc_storeWeak

// @function ca744 CLDCaret -native @16@0:8
CLDCaret_native_ca744:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	add	x0, x0, #24
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function ca75c CLDCaret -setNative: v24@0:8@16
CLDCaret_setNative__ca75c:
	mov	x1, x2
	add	x0, x0, #24
	b	imp_objc_storeWeak

// @function ca790 CLDCaret -target {CGRect={CGPoint=dd}{CGSize=dd}}16@0:8
CLDCaret_target_ca790:
	ldp	d0, d1, [x0, #168]
	ldp	d2, d3, [x0, #184]
	ret

// @function ca79c CLDCaret -setTarget: v48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDCaret_setTarget__ca79c:
	str	d0, [x0, #168]
	str	d1, [x0, #176]
	str	d2, [x0, #184]
	str	d3, [x0, #192]
	ret

// @function ca7b8 CLDCaret -setFront: v24@0:8d16
CLDCaret_setFront__ca7b8:
	str	d0, [x0, #48]
	ret

// @function ca7c8 CLDCaret -setBack: v24@0:8d16
CLDCaret_setBack__ca7c8:
	str	d0, [x0, #56]
	ret

// @function ca7d8 CLDCaret -setVf: v24@0:8d16
CLDCaret_setVf__ca7d8:
	str	d0, [x0, #64]
	ret

// @function ca7e8 CLDCaret -setVb: v24@0:8d16
CLDCaret_setVb__ca7e8:
	str	d0, [x0, #72]
	ret

// @function ca7f8 CLDCaret -setY: v24@0:8d16
CLDCaret_setY__ca7f8:
	str	d0, [x0, #80]
	ret

// @function ca808 CLDCaret -setH: v24@0:8d16
CLDCaret_setH__ca808:
	str	d0, [x0, #88]
	ret

// @function ca848 CLDCaret -setLastMove: v24@0:8d16
CLDCaret_setLastMove__ca848:
	str	d0, [x0, #96]
	ret

// @function ca858 CLDCaret -setLastNativeShown: v24@0:8d16
CLDCaret_setLastNativeShown__ca858:
	str	d0, [x0, #104]
	ret

// @function ca868 CLDCaret -setLastKey: v24@0:8d16
CLDCaret_setLastKey__ca868:
	str	d0, [x0, #112]
	ret

// @function ca878 CLDCaret -setTempo: v24@0:8d16
CLDCaret_setTempo__ca878:
	str	d0, [x0, #120]
	ret

// @function ca888 CLDCaret -setPulse: v24@0:8d16
CLDCaret_setPulse__ca888:
	str	d0, [x0, #128]
	ret

// @function ca8b0 CLDCaret -floating @16@0:8
CLDCaret_floating_ca8b0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	add	x0, x0, #144
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function ca8c8 CLDCaret -setFloating: v24@0:8@16
CLDCaret_setFloating__ca8c8:
	mov	x1, x2
	add	x0, x0, #144
	b	imp_objc_storeWeak

// @function ca8dc CLDCaret -setFloatLook: v24@0:8d16
CLDCaret_setFloatLook__ca8dc:
	str	d0, [x0, #152]
	ret

// @function ca8f8 CLDCaret -.cxx_destruct v16@0:8
CLDCaret__cxx_destruct_ca8f8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #160
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #144
	bl	imp_objc_destroyWeak
	add	x0, x19, #40
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #32
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #24
	bl	imp_objc_destroyWeak
	add	x0, x19, #16
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_destroyWeak
