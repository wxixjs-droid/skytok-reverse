// @function 1bcee0 CLDFloatBody -view @16@0:8
CLDFloatBody_view_1bcee0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	add	x0, x0, #8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 1bcef8 CLDFloatBody -setView: v24@0:8@16
CLDFloatBody_setView__1bcef8:
	mov	x1, x2
	add	x0, x0, #8
	b	imp_objc_storeWeak

// @function 1bcf20 CLDFloatBody -setOrigAlpha: v24@0:8d16
CLDFloatBody_setOrigAlpha__1bcf20:
	str	d0, [x0, #24]
	ret

// @function 1bcf28 CLDFloatBody -base {CGPoint=dd}16@0:8
CLDFloatBody_base_1bcf28:
	ldp	d0, d1, [x0, #56]
	ret

// @function 1bcf30 CLDFloatBody -setBase: v32@0:8{CGPoint=dd}16
CLDFloatBody_setBase__1bcf30:
	str	d0, [x0, #56]
	str	d1, [x0, #64]
	ret

// @function 1bcf3c CLDFloatBody -off {CGPoint=dd}16@0:8
CLDFloatBody_off_1bcf3c:
	ldp	d0, d1, [x0, #72]
	ret

// @function 1bcf44 CLDFloatBody -setOff: v32@0:8{CGPoint=dd}16
CLDFloatBody_setOff__1bcf44:
	str	d0, [x0, #72]
	str	d1, [x0, #80]
	ret

// @function 1bcf50 CLDFloatBody -vel {CGPoint=dd}16@0:8
CLDFloatBody_vel_1bcf50:
	ldp	d0, d1, [x0, #88]
	ret

// @function 1bcf58 CLDFloatBody -setVel: v32@0:8{CGPoint=dd}16
CLDFloatBody_setVel__1bcf58:
	str	d0, [x0, #88]
	str	d1, [x0, #96]
	ret

// @function 1bcf6c CLDFloatBody -setAngle: v24@0:8d16
CLDFloatBody_setAngle__1bcf6c:
	str	d0, [x0, #32]
	ret

// @function 1bcf7c CLDFloatBody -setSpin: v24@0:8d16
CLDFloatBody_setSpin__1bcf7c:
	str	d0, [x0, #40]
	ret

// @function 1bcf8c CLDFloatBody -setRadius: v24@0:8d16
CLDFloatBody_setRadius__1bcf8c:
	str	d0, [x0, #48]
	ret

// @function 1bcf94 CLDFloatBody -.cxx_destruct v16@0:8
CLDFloatBody__cxx_destruct_1bcf94:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #16
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_destroyWeak
