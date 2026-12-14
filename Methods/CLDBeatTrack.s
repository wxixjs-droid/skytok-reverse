// @function 1697fc CLDBeatTrack -times @16@0:8
CLDBeatTrack_times_1697fc:
	mov	w2, #8
	mov	w3, #0
	b	imp_objc_getProperty

// @function 169808 CLDBeatTrack -setTimes: v24@0:8@16
CLDBeatTrack_setTimes__169808:
	mov	w3, #8
	b	imp_objc_setProperty_nonatomic_copy

// @function 169810 CLDBeatTrack -power @16@0:8
CLDBeatTrack_power_169810:
	mov	w2, #16
	mov	w3, #0
	b	imp_objc_getProperty

// @function 16981c CLDBeatTrack -setPower: v24@0:8@16
CLDBeatTrack_setPower__16981c:
	mov	w3, #16
	b	imp_objc_setProperty_nonatomic_copy

// @function 169824 CLDBeatTrack -.cxx_destruct v16@0:8
CLDBeatTrack__cxx_destruct_169824:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #16
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
