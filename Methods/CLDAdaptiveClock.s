// @function 38424 CLDAdaptiveClock +tick: v24@0:8@16
CLDAdaptiveClock_class_tick__38424:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	x0, x2
	adrp	x8, #4112384
	ldr	x1, [x8, #184]  // sel timestamp
	bl	imp_objc_msgSend
	adrp	x8, #4108288
	ldr	x1, [x8, #1208]  // sel invalidate
	mov	x0, #0
	ldp	x29, x30, [sp], #16
	b	imp_objc_msgSend
