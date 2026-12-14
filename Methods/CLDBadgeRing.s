// @function d843c CLDBadgeRing -laidOut {CGRect={CGPoint=dd}{CGSize=dd}}16@0:8
CLDBadgeRing_laidOut_d843c:
	adrp	x8, #3477504
	ldrsw	x8, [x8, #2884]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	ret

// @function d8454 CLDBadgeRing -setLaidOut: v48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDBadgeRing_setLaidOut__d8454:
	adrp	x8, #3477504
	ldrsw	x8, [x8, #2884]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
	ret

// @function d851c CLDBadgeRing -.cxx_destruct v16@0:8
CLDBadgeRing__cxx_destruct_d851c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3477504
	ldrsw	x8, [x8, #2904]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3477504
	ldrsw	x8, [x8, #2900]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3477504
	ldrsw	x8, [x8, #2896]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3477504
	ldrsw	x8, [x8, #2892]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
