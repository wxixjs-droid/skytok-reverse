// @function 23bd6c CLDOwnButtonTarget +edit: v24@0:8@16
CLDOwnButtonTarget_class_edit__23bd6c:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x0, x2
	adrp	x8, #1642496
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x28, #1994752
	adrp	x27, #1994752
	adrp	x26, #1998848
	adrp	x19, #2019328
	cbz	x0, L23be38
	str	xzr, [sp, #8]
	ldr	x20, [x28, #2928]
	ldr	x22, [x27, #2936]
	mov	x24, x21
	ldr	x23, [x26, #1592]
L23bdd4:
	ldr	x0, [x19, #3104]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L23be0c
	mov	x0, x24
	bl	imp_objc_retain
	mov	x25, x0
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	str	x25, [sp, #8]
L23be0c:
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x25
	cbnz	x25, L23bdd4
	b	L23be3c
L23be38:
	str	xzr, [sp, #8]
L23be3c:
	adrp	x0, #1888256  // str "TIKTOKProfileEditMainViewController"
	add	x0, x0, #384
	bl	imp_NSClassFromString
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x21, L23bf30
	mov	x21, #0
	ldr	x23, [x28, #2928]
	ldr	x24, [x27, #2936]
	adrp	x8, #1998848
	ldr	x25, [x8, #2920]  // sel navigationController
	ldr	x26, [x26, #1592]
	mov	x27, x20
L23be78:
	ldr	x0, [x19, #3104]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L23bebc
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x28
L23bebc:
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	cbz	x28, L23bee8
	mov	x27, x28
	cbz	x21, L23be78
L23bee8:
	mov	x0, x28
	bl	imp_objc_release
	cbz	x22, L23bf38
	ldr	x19, [sp, #8]
	cbz	x21, L23bf3c
	adrp	x8, #1994752
	ldr	x1, [x8, #3184]  // sel new
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	cbz	x0, L23bf3c
	adrp	x8, #1998848
	ldr	x1, [x8, #3240]  // sel pushViewController:animated:
	mov	x0, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	b	L23c02c
L23bf30:
	mov	x0, x20
	bl	imp_objc_release
L23bf38:
	ldr	x19, [sp, #8]
L23bf3c:
	adrp	x8, #1994752
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L23bf68
	mov	x0, x23
	bl	imp_objc_retain
	b	L23bf80
L23bf68:
	adrp	x8, #1998848
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L23bf80:
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1888256  // str "\u0438\u0437\u043c\u0435\u043d\u0438\u0442\u044c"
	add	x8, x8, #416
	adrp	x9, #1888256  // str "\u0440\u0435\u0434\u0430\u043a\u0442"
	add	x9, x9, #448
	adrp	x10, #1888256  // str "edit"
	add	x10, x10, #480
	stp	x8, x9, [sp, #16]
	str	x10, [sp, #32]
	adrp	x8, #2019328
	ldr	x0, [x8, #2592]
	adrp	x8, #1994752
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #16
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	mov	x1, x24
	mov	x2, #0
	bl	sub_23c0a4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x23, L23c008
	mov	x0, x23
	bl	sub_23c550
	b	L23c024
L23c008:
	adrp	x8, #2015232
	ldr	x0, [x8, #2560]
	adrp	x8, #1990656
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #1884160  // str "profile buttons: TikTok's edit page and control not found"
	add	x2, x2, #512
	bl	imp_objc_msgSend
L23c024:
	mov	x0, x23
	bl	imp_objc_release
L23c02c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #1638400
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L23c084
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret
L23c084:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L23c09c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L23bf38
L23c09c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 23c77c CLDOwnButtonTarget +share: v24@0:8@16
CLDOwnButtonTarget_class_share__23c77c:
	sub	sp, sp, #448
	stp	x28, x27, [sp, #352]
	stp	x26, x25, [sp, #368]
	stp	x24, x23, [sp, #384]
	stp	x22, x21, [sp, #400]
	stp	x20, x19, [sp, #416]
	stp	x29, x30, [sp, #432]
	add	x29, sp, #432
	mov	x0, x2
	adrp	x8, #1638400
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x25, x0
	cbz	x0, L23c834
	adrp	x8, #1990656
	ldr	x19, [x8, #2928]  // sel class
	nop
	ldr	x20, [x8, #2936]
	adrp	x8, #1994752
	ldr	x21, [x8, #1592]  // sel nextResponder
	adrp	x24, #2015232
	mov	x22, x25
L23c7e0:
	ldr	x0, [x24, #3104]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	cbnz	w0, L23c840
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x23
	cbnz	x23, L23c7e0
	mov	x0, #0
	mov	x21, #0
	b	L23c84c
L23c834:
	mov	x21, #0
	mov	x0, x25
	b	L23c84c
L23c840:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x21, x0
L23c84c:
	bl	imp_objc_release
	adrp	x8, #1990656
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L23c87c
	mov	x0, x19
	bl	imp_objc_retain
	b	L23c894
L23c87c:
	adrp	x8, #1994752
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L23c894:
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1884160  // str "\u043f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f \u043f\u0440\u043e\u0444\u0438\u043b\u0435\u043c"
	add	x8, x8, #544
	adrp	x9, #1884160  // str "share profile"
	add	x9, x9, #576
	stp	x8, x9, [x29, #-128]
	adrp	x8, #1884160  // str "\u043f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f"
	add	x8, x8, #608
	adrp	x9, #1826816  // str "share"
	add	x9, x9, #704
	stp	x8, x9, [x29, #-112]
	adrp	x24, #2015232
	ldr	x0, [x24, #2592]
	adrp	x8, #1990656
	ldr	x23, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #128
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1994752
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x22, [sp, #32]
	mov	x0, x22
	mov	x1, x19
	mov	x2, x20
	bl	sub_23c0a4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x22, L23c954
	mov	x0, x22
	bl	sub_23c550
	ldr	x19, [sp, #32]
	b	L23cd64
L23c954:
	str	x22, [sp, #8]
	str	x21, [sp, #24]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x21, x0
	str	x25, [sp, #16]
	str	x0, [sp]
	cbz	x25, L23cba0
	adrp	x8, #1990656
	ldr	x9, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	adrp	x8, #1994752
	ldr	x8, [x8, #1592]  // sel nextResponder
	stp	x8, x9, [sp, #48]
	str	x23, [sp, #40]
L23c98c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	adrp	x8, #1744896  // str "user"
	add	x9, x8, #1920
	adrp	x8, #1814528  // str "userModel"
	add	x8, x8, #3744
	stp	x9, x8, [sp, #152]
	adrp	x8, #1884160  // str "profileUser"
	add	x8, x8, #640
	str	x8, [sp, #168]
	ldr	x0, [x24, #2592]
	add	x2, sp, #152
	mov	x1, x23
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #80
	add	x3, sp, #176
	str	x0, [sp, #72]
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L23cb68
	ldr	x8, [sp, #96]
	ldr	x28, [x8]
L23c9f8:
	mov	x20, #0
	adrp	x8, #1990656
	ldr	x22, [x8, #2832]  // sel respondsToSelector:
	nop
	ldr	x19, [x8, #2928]
	nop
	ldr	x23, [x8, #2936]
	nop
	ldr	x8, [x8, #2944]
	str	x8, [sp, #64]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L23ca28:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L23ca40
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
L23ca40:
	ldr	x8, [sp, #88]
	ldr	x24, [x8, x20, lsl #3]
	mov	x0, x24
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L23caac
	mov	x0, x21
	mov	x1, x24
	bl	sub_23cdc0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L23cab0
	mov	x0, x26
	adrp	x1, #1810432  // str "uniqueID"
	add	x1, x1, #4032
	bl	sub_23cdc0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L23cab8
	mov	x0, x24
	bl	imp_objc_retain
	b	L23cad0
L23caac:
	mov	x26, #0
L23cab0:
	mov	x25, #0
	b	L23cadc
L23cab8:
	mov	x0, x26
	adrp	x1, #1810432  // str "uniqueId"
	add	x1, x1, #4000
	bl	sub_23cdc0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L23cad0:
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
L23cadc:
	adrp	x8, #2015232
	ldr	x0, [x8, #2632]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L23cb10
	mov	x0, x25
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	cbnz	x0, L23cb50
L23cb10:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x27, x20
	b.ne	L23ca28
	add	x2, sp, #80
	add	x3, sp, #176
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L23c9f8
	mov	x25, #0
	b	L23cb58
L23cb50:
	mov	x0, x26
	bl	imp_objc_release
L23cb58:
	mov	x19, x21
	ldr	x23, [sp, #40]
	adrp	x24, #2015232
	b	L23cb70
L23cb68:
	mov	x25, #0
	mov	x19, x21
L23cb70:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	cbnz	x25, L23cba0
	cbnz	x21, L23c98c
L23cba0:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1990656
	ldr	x19, [x8, #2944]  // sel length
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	cbnz	x0, L23cc0c
	adrp	x8, #2015232
	ldr	x0, [x8, #2928]
	adrp	x8, #1990656
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1994752
	ldr	x1, [x8, #3504]  // sel currentUsername
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x25, x21
L23cc0c:
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x21, [sp, #24]
	cbz	x21, L23cd38
	cbz	x0, L23cd38
	adrp	x8, #2015232
	ldr	x19, [x8, #2792]
	adrp	x8, #1990656
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1884160  // str "https://www.tiktok.com/@"
	add	x0, x0, #704
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1990656
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2015232
	ldr	x0, [x8, #3920]
	bl	imp_objc_alloc
	mov	x20, x0
	str	x19, [sp, #144]
	ldr	x0, [x24, #2592]
	add	x2, sp, #144
	mov	x1, x23
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #2072]  // sel initWithActivityItems:applicationActivities:
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1998848
	ldr	x1, [x8, #2448]  // sel popoverPresentationController
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1998848
	ldr	x1, [x8, #2472]  // sel setSourceView:
	ldr	x2, [sp]
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x21, [sp, #24]
	bl	imp_objc_release
	adrp	x8, #1990656
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x21
	mov	x2, x20
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	b	L23cd54
L23cd38:
	adrp	x8, #2015232
	ldr	x0, [x8, #2560]
	adrp	x8, #1990656
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #1884160  // str "profile buttons: nothing to share (no share control, no handle)"
	add	x2, x2, #672
	bl	imp_objc_msgSend
L23cd54:
	ldr	x19, [sp, #32]
	mov	x0, x25
	bl	imp_objc_release
	ldp	x22, x25, [sp, #8]
L23cd64:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1638400
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L23cdbc
	ldp	x29, x30, [sp, #432]
	ldp	x20, x19, [sp, #416]
	ldp	x22, x21, [sp, #400]
	ldp	x24, x23, [sp, #384]
	ldp	x26, x25, [sp, #368]
	ldp	x28, x27, [sp, #352]
	add	sp, sp, #448
	ret
L23cdbc:
	bl	imp___stack_chk_fail
