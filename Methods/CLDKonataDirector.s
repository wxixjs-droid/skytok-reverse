// @function 1c4f44 CLDKonataDirector +shared @16@0:8
CLDKonataDirector_class_shared_1c4f44:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4734976
	ldr	x8, [x8, #2528]
	cmn	x8, #1
	b.ne	L1c4f6c
L1c4f5c:
	adrp	x8, #4734976
	ldr	x0, [x8, #2520]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
L1c4f6c:
	adrp	x0, #4734976
	add	x0, x0, #2528
	adrp	x1, #2215936
	add	x1, x1, #2144
	bl	imp_dispatch_once
	b	L1c4f5c

// @function 1c4fb8 CLDKonataDirector -refresh v16@0:8
CLDKonataDirector_refresh_1c4fb8:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2506752
	ldr	x0, [x8, #2568]
	adrp	x8, #2482176
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2224128  // str "feature.konata"
	add	x2, x2, #2048
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2498560
	ldr	x20, [x8, #2808]  // sel watch
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	w22, L1c51cc
	bl	imp_objc_release
	cbnz	x21, L1c50e8
	adrp	x8, #2502656
	ldr	x0, [x8, #2976]
	adrp	x8, #2498560
	ldr	x3, [x8, #2816]  // sel look
	adrp	x8, #2482176
	ldr	x1, [x8, #1224]  // sel scheduledTimerWithTimeInterval:target:selector:userInfo:repeats:
	nop
	ldr	d0, #636412
	mov	x2, x19
	mov	x4, #0
	mov	w5, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2498560
	ldr	x1, [x8, #2824]  // sel setWatch:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #840]  // sel setTolerance:
	nop
	ldr	d0, #636484
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2502656
	ldr	x0, [x8, #2560]
	adrp	x8, #2478080
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2347008  // str "konata: on"
	add	x2, x2, #416
	bl	imp_objc_msgSend
L1c50e8:
	adrp	x8, #2498560
	ldr	x1, [x8, #2832]  // sel paintWave
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2498560
	ldr	x20, [x8, #2840]  // sel stage
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1c52b4
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2498560
	ldr	x1, [x8, #2800]  // sel konatas
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x24, x0
	bl	sub_1c5378
	cmp	x24, x0
	b.ne	L1c52d0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #1968]  // sel scale
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	bl	sub_1c542c
	fabd	d8, d8, d0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	nop
	ldr	d0, #636292
	fcmp	d8, d0
	b.le	L1c529c
	b	L1c52e8
L1c51cc:
	bl	imp_objc_release
	cbz	x21, L1c529c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2498560
	ldr	x1, [x8, #2824]  // sel setWatch:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2498560
	ldr	x1, [x8, #2848]  // sel show:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2498560
	ldr	x1, [x8, #2840]  // sel stage
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2498560
	ldr	x1, [x8, #2856]  // sel setStage:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2490368
	ldr	x1, [x8, #3384]  // sel setPlaced:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2502656
	ldr	x0, [x8, #2560]
	adrp	x8, #2478080
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2347008  // str "konata: off"
	add	x2, x2, #448
	bl	imp_objc_msgSend
L1c529c:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	ret
L1c52b4:
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release
L1c52d0:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1c52e8:
	adrp	x8, #2498560
	ldr	x1, [x8, #2848]  // sel show:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2498560
	ldr	x1, [x8, #2856]  // sel setStage:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2490368
	ldr	x1, [x8, #3384]  // sel setPlaced:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2498560
	ldr	x1, [x8, #2864]  // sel setWaveWidth:
	fmov	d0, xzr
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_msgSend

// @function 1c54ec CLDKonataDirector -makeStage @16@0:8
CLDKonataDirector_makeStage_1c54ec:
	sub	sp, sp, #400
	stp	d11, d10, [sp, #272]
	stp	d9, d8, [sp, #288]
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x24, x0
	adrp	x8, #2125824
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #2506752
	ldr	x0, [x8, #584]
	adrp	x8, #2478080
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	adrp	x8, #2478080
	ldr	x26, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #240]  // sel setZPosition:
	nop
	ldr	d0, #636428
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2502656
	ldr	x0, [x8, #3376]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #2347008  // str "cld.wave"
	add	x2, x2, #480
	bl	imp_objc_msgSend
	adrp	x8, #2502656
	ldr	x0, [x8, #2696]
	adrp	x8, #2478080
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #824]  // sel setFillColor:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2482176
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	nop
	ldr	d0, #636956
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2125824
	ldr	x8, [x8, #960]
	ldr	x19, [x8]
	adrp	x8, #2494464
	ldr	x21, [x8]  // sel setLineCap:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2125824
	ldr	x8, [x8, #968]
	ldr	x2, [x8]
	adrp	x8, #2494464
	ldr	x1, [x8, #8]  // sel setLineJoin:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2482176
	ldr	x1, [x8]  // sel addSublayer:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2498560
	ldr	x1, [x8, #2872]  // sel setWave:
	mov	x0, x20
	str	x22, [sp, #8]
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #1310720
	ldr	q0, [x8, #3536]
	nop
	ldr	q1, [x8, #3552]
	stp	q0, q1, [x29, #-176]
	mov	x8, #211106232532992
	movk	x8, #16464, lsl #48
	stur	x8, [x29, #-144]
	adrp	x8, #1310720
	ldr	q0, [x8, #3568]
	nop
	ldr	q1, [x8, #3584]
	stp	q0, q1, [sp, #160]
	mov	x8, #15729
	movk	x8, #55050, lsl #16
	movk	x8, #28835, lsl #32
	movk	x8, #16365, lsl #48
	str	x8, [sp, #192]
	adrp	x8, #2502656
	ldr	x0, [x8, #2784]
	adrp	x8, #2478080
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	sub_1c5378
	cmp	x0, #1
	b.lt	L1c5a64
	mov	x21, x0
	mov	x22, #0
	adrp	x8, #2478080
	ldr	x9, [x8, #3088]  // sel initWithImage:
	nop
	ldr	x8, [x8, #3016]
	stp	x8, x9, [sp, #144]
	adrp	x8, #2482176
	ldr	x9, [x8, #40]  // sel setUserInteractionEnabled:
	adrp	x8, #2498560
	ldr	x8, [x8, #2880]  // sel setSide:
	stp	x8, x9, [sp, #128]
	adrp	x8, #2498560
	ldr	x9, [x8, #2744]  // sel setSpeed:
	nop
	ldr	x8, [x8, #2888]
	stp	x8, x9, [sp, #112]
	adrp	x8, #2498560
	ldr	x9, [x8, #2896]  // sel setHopMin:
	nop
	ldr	x8, [x8, #2904]
	stp	x8, x9, [sp, #96]
	adrp	x8, #2498560
	adrp	x9, #2498560
	ldr	x11, [x8, #2912]
	nop
	adrp	x10, #2486272
	ldr	x9, [x9, #2920]
	stp	x9, x11, [sp, #80]
	adrp	x9, #2494464
	adrp	x11, #2498560
	ldr	x13, [x8, #2928]
	adrp	x8, #2482176
	adrp	x12, #2482176
	ldr	x10, [x10, #1168]
	stp	x10, x13, [sp, #64]
	adrp	x10, #2498560
	adrp	x13, #2478080
	ldr	x14, [x9, #400]
	adrp	x9, #2478080
	ldr	x11, [x11, #192]
	stp	x11, x14, [sp, #48]
	ldr	x11, [x8, #3880]
	fmov	d8, #1.00000000
	ldr	x19, [x12, #3896]
	ldr	x8, [x10, #2936]
	stp	x8, x11, [sp, #32]
	ldr	x10, [x13, #3032]
	fmov	d9, #0.50000000
	ldr	x8, [x9, #3936]
	stp	x8, x10, [sp, #16]
L1c57f8:
	and	x8, x22, #0xffffffff
	mov	w9, #52429
	movk	w9, #52428, lsl #16
	mul	x8, x8, x9
	lsr	x8, x8, #34
	mov	x23, x26
	mov	x26, x24
	add	w24, w8, w8, lsl #2
	adrp	x8, #2506752
	ldr	x0, [x8, #592]
	bl	imp_objc_alloc
	mov	x28, x0
	bl	sub_1c5ae4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x20
	mov	x20, x0
	mov	x0, x28
	ldr	x1, [sp, #152]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #144]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #136]
	mov	w2, #1
	bl	imp_objc_msgSend
	bl	sub_1c542c
	mov	v10.16b, v0.16b
	sub	w20, w22, w24
	tst	w22, #0x1
	cset	w8, eq
	adrp	x9, #1310720
	add	x9, x9, #3600
	ldr	d0, [x9, w8, uxtw #3]
	cmp	x22, #5
	fcsel	d0, d8, d0, lo
	sub	x8, x29, #176
	ldr	d1, [x8, w20, uxtw #3]
	fmul	d1, d10, d1
	fmul	d0, d0, d1
	mov	x0, x28
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	add	x8, sp, #160
	ldr	d0, [x8, w20, uxtw #3]
	mov	x0, x28
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #112]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #1347584
	add	x8, x8, #632
	add	x24, x8, w20, uxtw #4
	ldr	d0, [x24]
	fmul	d0, d10, d0
	mov	x0, x28
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	ldr	d0, [x24, #8]
	mov	x24, x26
	mov	x26, x23
	fmul	d0, d10, d0
	mov	x0, x28
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	adrp	x8, #1347584
	add	x8, x8, #712
	add	x20, x8, w20, uxtw #4
	ldr	d0, [x20]
	fmul	d0, d10, d0
	mov	x0, x28
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	ldr	d0, [x20, #8]
	fmul	d0, d10, d0
	mov	x0, x28
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x20, [sp, #72]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v3.16b, v0.16b
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x28
	ldr	x1, [sp, #64]
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #56]
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2502656
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	ldp	x23, x3, [sp, #40]
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x28
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2502656
	ldr	x0, [x8, #3616]
	bl	imp_objc_alloc
	mov	x1, x23
	mov	x2, x24
	ldr	x3, [sp, #32]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x28
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x20, x25
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #24]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #16]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x21, x22
	b.ne	L1c57f8
L1c5a64:
	adrp	x8, #2498560
	ldr	x1, [x8, #2944]  // sel setKonatas:
	mov	x0, x20
	mov	x2, x27
	bl	imp_objc_msgSend
	bl	sub_1c542c
	adrp	x8, #2482176
	ldr	x1, [x8, #712]  // sel setScale:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2125824
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c5ae0
	mov	x0, x20
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	ldp	d9, d8, [sp, #288]
	ldp	d11, d10, [sp, #272]
	add	sp, sp, #400
	b	imp_objc_autoreleaseReturnValue
L1c5ae0:
	bl	imp___stack_chk_fail

// @function 1c5c1c CLDKonataDirector -paintWave v16@0:8
CLDKonataDirector_paintWave_1c5c1c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2498560
	ldr	x1, [x8, #2840]  // sel stage
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2498560
	ldr	x1, [x8, #2952]  // sel wave
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L1c5c74
	nop
	ldr	d0, #633360
	mov	x0, x19
	bl	sub_1c5c84
L1c5c74:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1c5ec4 CLDKonataDirector -buildWave: v24@0:8d16
CLDKonataDirector_buildWave__1c5ec4:
	sub	sp, sp, #192
	stp	d15, d14, [sp, #32]
	stp	d13, d12, [sp, #48]
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	v8.16b, v0.16b
	mov	x19, x0
	adrp	x8, #2498560
	ldr	x22, [x8, #2840]  // sel stage
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2498560
	ldr	x1, [x8, #2952]  // sel wave
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L1c63dc
	adrp	x8, #2498560
	ldr	x1, [x8, #2960]  // sel waveWidth
	mov	x0, x19
	bl	imp_objc_msgSend
	fabd	d0, d8, d0
	fmov	d1, #0.50000000
	fcmp	d0, d1
	b.mi	L1c63dc
	adrp	x8, #2498560
	ldr	x1, [x8, #2864]  // sel setWaveWidth:
	mov	x0, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2502656
	ldr	x0, [x8, #3200]
	adrp	x8, #2482176
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	adrp	x8, #1310720
	ldr	d9, [x8, #3320]
	fmov	d10, xzr
	fmov	d0, xzr
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #1310720
	ldr	d0, [x8, #3328]
	fadd	d8, d8, d0
	fcmp	d8, #0.0
	b.lt	L1c6018
	adrp	x8, #2482176
	ldr	x23, [x8, #2280]  // sel addLineToPoint:
	nop
	ldr	d11, #632424
	nop
	ldr	d12, #632856
	fmov	d13, #3.50000000
	fmov	d14, #2.00000000
L1c5fe4:
	fdiv	d0, d10, d11
	fadd	d0, d0, d0
	fmul	d0, d0, d12
	bl	imp_sin
	fmul	d0, d0, d13
	fadd	d1, d0, d9
	mov	x0, x21
	mov	x1, x23
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	fadd	d10, d10, d14
	fcmp	d10, d8
	b.ls	L1c5fe4
L1c6018:
	adrp	x23, #2498560
	ldr	x0, [x23, #2856]
	adrp	x8, #2478080
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2856]
	adrp	x8, #2478080
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2482176
	ldr	x1, [x8, #1168]  // sel setBounds:
	adrp	x8, #1306624
	ldr	d3, [x8, #3336]
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2490368
	ldr	x1, [x8, #400]  // sel setAnchorPoint:
	fmov	d1, #0.50000000
	fmov	d0, xzr
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	adrp	x8, #2478080
	ldr	x1, [x8, #4048]  // sel CGPath
	str	x0, [sp, #24]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #4056]  // sel setPath:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2478080
	ldr	x21, [x8, #4072]  // sel removeAnimationForKey:
	adrp	x2, #2285568  // str "cld.flow"
	add	x2, x2, #1280
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x2, #2342912  // str "cld.breath"
	add	x2, x2, #512
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2494464
	ldr	x1, [x8, #2968]  // sel ground
	bl	imp_objc_msgSend
	mov	v1.16b, v0.16b
	adrp	x8, #2486272
	ldr	x1, [x8, #3648]  // sel setPosition:
	fmov	d0, xzr
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x24, #2498560
	ldr	x0, [x24, #3480]
	adrp	x8, #2478080
	ldr	x26, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #2281472  // str "position.x"
	add	x2, x2, #256
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	nop
	ldr	x0, [x23, #2576]
	adrp	x8, #2473984
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x22
	str	x1, [sp, #16]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2576]
	adrp	x8, #2473984
	ldr	x25, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1306624
	ldr	d0, [x8, #3344]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2482176
	ldr	x28, [x8, #736]  // sel setToValue:
	mov	x0, x22
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2482176
	ldr	x21, [x8, #8]  // sel setDuration:
	adrp	x8, #1306624
	ldr	d0, [x8, #3352]
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2482176
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x22
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	adrp	x8, #2482176
	ldr	x27, [x8, #744]  // sel setRemovedOnCompletion:
	mov	x0, x22
	mov	x1, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	cbz	x22, L1c6260
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	mov	w8, #1114636288
	fmov	s1, w8
	fmov	s0, #30.00000000
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
	adrp	x8, #2482176
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L1c6260:
	adrp	x8, #2482176
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #2285568  // str "cld.flow"
	add	x3, x3, #1280
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	ldr	x0, [x24, #3480]
	adrp	x2, #2281472  // str "transform.scale.y"
	add	x2, x2, #2912
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x26, #2498560
	ldr	x0, [x26, #2576]
	fmov	d0, #0.75000000
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	ldr	x1, [sp, #16]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x26, #2576]
	nop
	ldr	d0, #634508
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	mov	x1, x28
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	nop
	ldr	d0, #633632
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2490368
	ldr	x1, [x8, #528]  // sel setAutoreverses:
	mov	x0, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x23
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2498560
	ldr	x0, [x8, #3704]
	adrp	x8, #2121728
	ldr	x8, [x8, #984]
	ldr	x2, [x8]
	adrp	x8, #2482176
	ldr	x1, [x8, #3080]  // sel functionWithName:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #3088]  // sel setTimingFunction:
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2498560
	ldr	x0, [x8, #2856]
	adrp	x8, #2478080
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x8, #2494464
	ldr	x1, [x8, #2832]  // sel paintWave
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
L1c63dc:
	mov	x0, x20
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	ldp	d13, d12, [sp, #48]
	ldp	d15, d14, [sp, #32]
	add	sp, sp, #192
	b	imp_objc_release

// @function 1c6410 CLDKonataDirector -look v16@0:8
CLDKonataDirector_look_1c6410:
	stp	d15, d14, [sp, #-160]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	sub	sp, sp, #912
	mov	x21, x0
	adrp	x8, #2121728
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #2498560
	ldr	x0, [x8, #2568]
	adrp	x8, #2473984
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2473984
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2215936  // str "feature.konata"
	add	x2, x2, #2048
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, L1c6cec
	stp	x21, x22, [sp, #48]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #352]
	adrp	x8, #2498560
	ldr	x0, [x8, #2992]
	adrp	x8, #2478080
	ldr	x1, [x8, #944]  // sel sharedApplication
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2473984
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #320
	add	x3, sp, #768
	mov	x0, x20
	str	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, #0
	cbz	x0, L1c6704
	ldr	x8, [sp, #336]
	ldr	x22, [x8]
	adrp	x8, #2121728
	ldr	x8, [x8, #720]
	adrp	x9, #2473984
	adrp	x10, #2473984
	adrp	x11, #2478080
	ldr	d8, [x8]
	adrp	x8, #2478080
	adrp	x24, #2498560
	adrp	x25, #2478080
	adrp	x28, #2478080
	str	x20, [sp, #88]
	str	x22, [sp, #72]
L1c6550:
	mov	x21, #0
	ldr	x27, [x9, #2928]
	ldr	x26, [x10, #2936]
	ldr	x9, [x11, #1520]
	ldr	x8, [x8, #960]
	str	x8, [sp, #96]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x9, x8, [sp, #112]
	str	x27, [sp, #80]
L1c6578:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1c6590
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1c6590:
	ldr	x8, [sp, #328]
	ldr	x19, [x8, x21, lsl #3]
	ldr	x0, [x24, #3000]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L1c65c8
	mov	x0, x19
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	cbz	x0, L1c65dc
L1c65c8:
	add	x21, x21, #1
	ldr	x8, [sp, #120]
	cmp	x21, x8
	b.ne	L1c6578
	b	L1c66d8
L1c65dc:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	mov	x0, x19
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #256
	add	x3, sp, #640
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c66c0
	ldr	x8, [sp, #272]
	ldr	x20, [x8]
L1c6620:
	mov	x27, #0
	ldr	x22, [x25, #968]
	ldr	x24, [x28, #1432]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L1c6634:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1c664c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1c664c:
	ldr	x8, [sp, #264]
	ldr	x28, [x8, x27, lsl #3]
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c6720
	cbnz	x23, L1c6690
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d0, d8
	b.ne	L1c668c
	mov	x0, x28
	bl	imp_objc_retain
	mov	x23, x0
	b	L1c6690
L1c668c:
	mov	x23, #0
L1c6690:
	add	x27, x27, #1
	cmp	x25, x27
	b.ne	L1c6634
	add	x2, sp, #256
	add	x3, sp, #640
	mov	x0, x19
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x25, #2478080
	adrp	x28, #2478080
	cbnz	x0, L1c6620
L1c66c0:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x27, x20, [sp, #80]
	ldr	x22, [sp, #72]
	adrp	x24, #2498560
	b	L1c65c8
L1c66d8:
	add	x2, sp, #320
	add	x3, sp, #768
	mov	x0, x20
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2473984
	adrp	x10, #2473984
	adrp	x11, #2478080
	adrp	x8, #2478080
	cbnz	x0, L1c6550
L1c6704:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_retain
	mov	x22, x0
	mov	x23, x0
	b	L1c673c
L1c6720:
	mov	x0, x28
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
L1c673c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_autorelease
	bl	imp_objc_retain
	str	x0, [sp, #88]
	cbz	x0, L1c6828
	mov	x20, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #976]  // sel rootViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2473984
	ldr	x19, [x8, #3816]  // sel presentedViewController
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1c6818
	adrp	x8, #2478080
	ldr	x22, [x8, #1296]  // sel isBeingDismissed
L1c679c:
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w24, #0, L1c6830
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x25, x21
	cbnz	x0, L1c679c
	mov	x25, x21
L1c6818:
	str	x25, [sp, #96]
	mov	x0, x23
	bl	imp_objc_release
	b	L1c6834
L1c6828:
	mov	x22, #0
	b	L1c6c34
L1c6830:
	str	x25, [sp, #96]
L1c6834:
	adrp	x8, #2473984
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	str	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	bl	imp_CGRectGetMidX
	mov	v10.16b, v0.16b
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMidY
	mov	v11.16b, v0.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #352]
	adrp	x8, #4726784
	ldr	x0, [x8, #2624]
	adrp	x8, #2478080
	ldr	x1, [x8, #3800]  // sel allObjects
	str	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	add	x2, sp, #320
	add	x3, sp, #768
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c6a14
	ldr	x8, [sp, #336]
	ldr	x25, [x8]
L1c68c8:
	mov	x20, #0
	adrp	x8, #2478080
	ldr	x19, [x8, #1280]  // sel window
	nop
	ldr	x24, [x8, #1544]
	adrp	x8, #2473984
	ldr	x8, [x8, #3176]  // sel view
	str	x8, [sp, #112]
	adrp	x8, #2478080
	ldr	x8, [x8, #1552]  // sel isDescendantOfView:
	str	x8, [sp, #80]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L1c68fc:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1c6914
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L1c6914:
	ldr	x8, [sp, #328]
	ldr	x27, [x8, x20, lsl #3]
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [sp, #88]
	cmp	x0, x8
	b.eq	L1c694c
	mov	x0, x21
	bl	imp_objc_release
	b	L1c69ec
L1c694c:
	mov	x0, x27
	bl	sub_1dac20
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L1c69ec
	mov	x0, x27
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v4.16b, v10.16b
	mov	v5.16b, v11.16b
	bl	imp_CGRectContainsPoint
	cbz	w0, L1c69ec
	ldr	x0, [sp, #96]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1c6c10
	mov	x21, x0
	ldr	x0, [sp, #96]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x27
	ldr	x1, [sp, #80]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w23, #0, L1c6c10
L1c69ec:
	add	x20, x20, #1
	cmp	x28, x20
	b.ne	L1c68fc
	add	x2, sp, #320
	add	x3, sp, #768
	mov	x0, x26
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1c68c8
L1c6a14:
	mov	x0, x26
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	adrp	x8, #4726784
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	add	x2, sp, #256
	add	x3, sp, #640
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c6c08
	ldr	x8, [sp, #272]
	ldr	x19, [x8]
	fmov	d0, #0.50000000
	fmul	d12, d9, d0
	fmov	d0, #1.00000000
	fadd	d13, d8, d0
	fmov	d14, #-1.00000000
	ldr	x20, [sp, #88]
L1c6a7c:
	mov	x25, #0
	adrp	x8, #2478080
	ldr	x27, [x8, #1280]  // sel window
	nop
	ldr	x8, [x8, #1544]
	str	x8, [sp, #112]
	adrp	x8, #2473984
	ldr	x9, [x8, #3176]  // sel view
	adrp	x8, #2478080
	ldr	x8, [x8, #1552]  // sel isDescendantOfView:
	stp	x8, x9, [sp, #72]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L1c6ab0:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1c6ac8
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L1c6ac8:
	ldr	x8, [sp, #264]
	ldr	x22, [x8, x25, lsl #3]
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, x20
	b.eq	L1c6afc
	mov	x0, x21
	bl	imp_objc_release
	b	L1c6be0
L1c6afc:
	mov	x0, x22
	bl	sub_1dac20
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w23, #0, L1c6be0
	mov	x0, x22
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #112]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	bl	imp_CGRectGetMinY
	fcmp	d0, d12
	b.mi	L1c6be0
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinX
	fcmp	d0, d14
	b.mi	L1c6be0
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxX
	fcmp	d0, d13
	b.gt	L1c6be0
	ldr	x0, [sp, #96]
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1c6c18
	mov	x21, x0
	ldr	x0, [sp, #96]
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	ldr	x1, [sp, #72]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w24, #0, L1c6c18
L1c6be0:
	add	x25, x25, #1
	cmp	x28, x25
	b.ne	L1c6ab0
	add	x2, sp, #256
	add	x3, sp, #640
	mov	x0, x26
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1c6a7c
L1c6c08:
	mov	x22, #0
	b	L1c6c24
L1c6c10:
	mov	x0, x27
	b	L1c6c1c
L1c6c18:
	mov	x0, x22
L1c6c1c:
	bl	imp_objc_retain
	mov	x22, x0
L1c6c24:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
L1c6c34:
	ldr	x20, [sp, #48]
	ldr	x8, [sp, #88]
	cbz	x8, L1c6c8c
	adrp	x8, #4726784
	ldrb	w8, [x8, #2536]
	tbnz	w8, #0, L1c6c8c
	bl	sub_246678
	tbnz	w0, #0, L1c6c8c
	adrp	x8, #2498560
	ldr	x0, [x8, #2992]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x21, L1c6d34
L1c6c8c:
	adrp	x8, #2494464
	ldr	x1, [x8, #2848]  // sel show:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	bl	sub_246678
	cbz	w0, L1c6cdc
	adrp	x8, #2494464
	ldr	x1, [x8, #2840]  // sel stage
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2473984
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
L1c6cd4:
	mov	x0, x24
	bl	imp_objc_release
L1c6cdc:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
L1c6cec:
	ldur	x8, [x29, #-160]
	adrp	x9, #2121728
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c7520
	add	sp, sp, #912
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #160
	ret
L1c6d34:
	adrp	x8, #2494464
	ldr	x19, [x8, #2840]  // sel stage
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbnz	x21, L1c6d94
	adrp	x8, #2494464
	ldr	x1, [x8, #2976]  // sel makeStage
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2494464
	ldr	x1, [x8, #2856]  // sel setStage:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1c6d94:
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2473984
	ldr	x26, [x8, #3160]  // sel setHidden:
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2478080
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	ldr	x20, [sp, #88]
	cmp	x19, x20
	b.eq	L1c6e00
	adrp	x8, #2473984
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
L1c6e00:
	adrp	x8, #2478080
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #2473984
	ldr	x25, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L1c6e78
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #2473984
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x24
	bl	imp_objc_msgSend
L1c6e78:
	adrp	x8, #2478080
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #1448]  // sel lastObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	x21, x24
	b.eq	L1c6ed4
	adrp	x8, #2478080
	ldr	x1, [x8, #1848]  // sel bringSubviewToFront:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
L1c6ed4:
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	fmov	d0, #-6.00000000
	fadd	d10, d3, d0
	nop
	ldr	d0, #628596
	fmul	d11, d3, d0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	adrp	x8, #2478080
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	mov	x0, x19
	bl	imp_objc_release
	fsub	d0, d8, d9
	adrp	x8, #1306624
	ldr	d1, [x8, #3360]
	fadd	d0, d0, d1
	fmov	d1, #20.00000000
	fadd	d8, d0, d1
	bl	sub_1c7524
	fadd	d0, d0, d8
	fcmp	d11, d0
	fcsel	d0, d0, d11, mi
	fcmp	d10, d0
	fcsel	d8, d10, d0, mi
	adrp	x8, #2494464
	ldr	x1, [x8, #2968]  // sel ground
	mov	x0, x24
	bl	imp_objc_msgSend
	fabd	d0, d8, d0
	fmov	d11, #0.50000000
	fcmp	d0, d11
	adrp	x23, #2494464
	b.le	L1c7030
	adrp	x8, #2494464
	ldr	x1, [x8, #2984]  // sel setGround:
	mov	x0, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x20, #2498560
	ldr	x0, [x20, #2856]
	adrp	x8, #2478080
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	adrp	x8, #2478080
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x19, [x23, #2952]
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #3792]  // sel position
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #3648]  // sel setPosition:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x20, #2856]
	adrp	x8, #2473984
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
L1c7030:
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v0.16b, v2.16b
	adrp	x8, #2490368
	ldr	x19, [x8, #2992]  // sel buildWave:
	ldr	x20, [sp, #48]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CACurrentMediaTime
	cbz	x22, L1c7070
	adrp	x8, #2490368
	ldr	x1, [x8, #3000]  // sel setLastVideo:
	mov	x0, x20
	bl	imp_objc_msgSend
L1c7070:
	adrp	x8, #2494464
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2469888
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2338816  // str "konata.wave"
	add	x2, x2, #544
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	str	x22, [sp, #32]
	str	x20, [sp, #16]
	cbz	x20, L1c70d4
	adrp	x8, #2473984
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L1c70d8
L1c70d4:
	mov	w0, #1
L1c70d8:
	eor	w22, w0, #0x1
	ldr	x21, [x23, #2952]
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w22, #0, L1c718c
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2473984
	ldr	x1, [x8, #4080]  // sel animationForKey:
	adrp	x2, #2281472  // str "cld.flow"
	add	x2, x2, #1280
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x22, L1c718c
	adrp	x8, #2490368
	ldr	x1, [x8, #2864]  // sel setWaveWidth:
	fmov	d0, xzr
	ldr	x20, [sp, #48]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v0.16b, v2.16b
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
L1c718c:
	str	x25, [sp, #8]
	bl	sub_1c4dcc
	str	x0, [sp, #120]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
	adrp	x8, #2490368
	ldr	x1, [x8, #2800]  // sel konatas
	str	x24, [sp, #24]
	mov	x0, x24
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #192
	add	x3, sp, #512
	str	x0, [sp, #56]
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #80]
	cbz	x0, L1c735c
	ldr	x8, [sp, #208]
	ldr	x9, [sp, #120]
	and	x19, x9, #0xfffffffffffffffd
	ldr	x8, [x8]
	str	x8, [sp, #64]
L1c71f8:
	mov	x20, #0
	adrp	x8, #2473984
	ldr	x8, [x8, #1384]  // sel gestureRecognizers
	str	x8, [sp, #72]
L1c7208:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	ldr	x9, [sp, #64]
	cmp	x8, x9
	b.eq	L1c7224
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
L1c7224:
	ldr	x8, [sp, #200]
	str	x20, [sp, #96]
	ldr	x0, [x8, x20, lsl #3]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #128
	add	x3, sp, #384
	str	x0, [sp, #112]
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c7320
	mov	x26, x0
	ldr	x8, [sp, #144]
	ldr	x22, [x8]
L1c7274:
	mov	x20, #0
	adrp	x8, #2469888
	ldr	x23, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	adrp	x8, #2473984
	ldr	x21, [x8, #2744]  // sel setEnabled:
L1c7290:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1c72a8
	ldr	x0, [sp, #112]
	bl	imp_objc_enumerationMutation
L1c72a8:
	cmp	x19, #0
	cset	w27, eq
	ldr	x8, [sp, #120]
	cmp	x8, #2
	cset	w25, lo
	ldr	x8, [sp, #136]
	ldr	x28, [x8, x20, lsl #3]
	adrp	x8, #2494464
	ldr	x0, [x8, #3352]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	w2, w25, w27, ne
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	add	x20, x20, #1
	cmp	x20, x26
	b.lo	L1c7290
	add	x2, sp, #128
	add	x3, sp, #384
	ldp	x1, x0, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L1c7274
L1c7320:
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x20, [sp, #96]
	add	x20, x20, #1
	ldr	x8, [sp, #80]
	cmp	x20, x8
	b.lo	L1c7208
	add	x2, sp, #192
	add	x3, sp, #512
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #80]
	cbnz	x0, L1c71f8
L1c735c:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	adrp	x8, #2482176
	ldr	x1, [x8, #3488]  // sel placed
	ldr	x19, [sp, #48]
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x24, [sp, #24]
	tbnz	w0, #0, L1c74fc
	adrp	x8, #2482176
	ldr	x1, [x8, #3384]  // sel setPlaced:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	bl	imp_CACurrentMediaTime
	mov	v10.16b, v0.16b
	mov	x0, x24
	ldr	x21, [sp, #40]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2469888
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L1c74d8
	mov	x20, #0
	adrp	x8, #2469888
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	ucvtf	d12, x19
	adrp	x8, #2490368
	ldr	x25, [x8, #3008]  // sel setX:
	adrp	x8, #2482176
	ldr	x27, [x8, #3528]  // sel setY:
	adrp	x8, #2473984
	ldr	x28, [x8, #3176]  // sel setState:
	nop
	ldr	d0, #627224
	fadd	d10, d10, d0
	nop
	ldr	d13, #629820
	nop
	ldr	d14, #628788
	adrp	x8, #2490368
	ldr	x26, [x8, #3016]  // sel setWakeAt:
L1c7430:
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	ldr	x21, [sp, #40]
	bl	imp_objc_release
	ucvtf	d15, x20
	fadd	d0, d15, d11
	fmul	d0, d0, d13
	fdiv	d0, d0, d12
	fadd	d0, d0, d14
	fmul	d0, d9, d0
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	fmul	d0, d15, d11
	fadd	d0, d10, d0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x19, x20
	b.ne	L1c7430
L1c74d8:
	adrp	x8, #2494464
	ldr	x0, [x8, #2560]
	adrp	x8, #2469888
	ldr	x1, [x8, #2712]  // sel log:
	str	d8, [sp]
	adrp	x2, #2338816  // str "konata: shown, ground y=%.0f"
	add	x2, x2, #576
	bl	imp_objc_msgSend
	ldr	x19, [sp, #48]
L1c74fc:
	adrp	x8, #2490368
	ldr	x1, [x8, #2848]  // sel show:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x22, [sp, #32]
	b	L1c6cd4
L1c7520:
	bl	imp___stack_chk_fail

// @function 1c75e0 CLDKonataDirector -show: v20@0:8B16
CLDKonataDirector_show__1c75e0:
	sub	sp, sp, #160
	stp	d11, d10, [sp, #80]
	stp	d9, d8, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x2
	mov	x19, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #4032]  // sel shown
	bl	imp_objc_msgSend
	cmp	w0, w21
	b.eq	L1c788c
	adrp	x8, #2486272
	ldr	x1, [x8, #4024]  // sel setShown:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2490368
	ldr	x20, [x8, #3024]  // sel link
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	w21, L1c76e8
	mov	x0, x22
	bl	imp_objc_release
	cbnz	x22, L1c7828
	adrp	x8, #2494464
	ldr	x0, [x8, #3576]
	adrp	x8, #2478080
	ldr	x3, [x8, #1544]  // sel step:
	nop
	ldr	x1, [x8, #1592]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2490368
	ldr	x1, [x8, #3032]  // sel setLink:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2494464
	ldr	x0, [x8, #2568]
	adrp	x8, #2469888
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2473984
	ldr	x1, [x8, #2064]  // sel perfMode
	bl	imp_objc_msgSend
	mov	w8, #1114636288
	fmov	s0, w8
	cbz	w0, L1c7764
	mov	v1.16b, v0.16b
	mov	v2.16b, v0.16b
	b	L1c7770
L1c76e8:
	adrp	x8, #2473984
	ldr	x1, [x8, #1208]  // sel invalidate
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2490368
	ldr	x1, [x8, #3032]  // sel setLink:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2494464
	ldr	x0, [x8, #2744]
	adrp	x8, #2117632
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #626452
	adr	x8, #448
	nop
	adrp	x9, #2117632
	add	x9, x9, #2368
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	str	x19, [sp, #32]
	adrp	x8, #2473984
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	nop
	ldr	d0, #626600
	mov	x2, sp
	b	L1c7888
L1c7764:
	mov	w8, #1123024896
	fmov	s1, w8
	mov	v2.16b, v1.16b
L1c7770:
	bl	imp_CAFrameRateRangeMake
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2494464
	ldr	x0, [x8, #3584]
	adrp	x8, #2478080
	ldr	x1, [x8, #1600]  // sel mainRunLoop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2117632
	ldr	x8, [x8, #264]
	ldr	x3, [x8]
	adrp	x8, #2478080
	ldr	x1, [x8, #1608]  // sel addToRunLoop:forMode:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1c7828:
	adrp	x8, #2490368
	ldr	x1, [x8, #3040]  // sel setLast:
	fmov	d0, xzr
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2494464
	ldr	x0, [x8, #2744]
	adrp	x8, #2117632
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	nop
	ldr	d0, #626156
	adr	x8, #80
	nop
	adrp	x9, #2117632
	add	x9, x9, #2368
	str	d0, [sp, #48]
	stp	x8, x9, [sp, #56]
	str	x19, [sp, #72]
	adrp	x8, #2473984
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	nop
	ldr	d0, #626392
	add	x2, sp, #40
L1c7888:
	bl	imp_objc_msgSend
L1c788c:
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	add	sp, sp, #160
	ret

// @function 1c7938 CLDKonataDirector -dustAt:ground:power:side: v48@0:8d16d24d32d40
CLDKonataDirector_dustAt_ground_power_side__1c7938:
	stp	d15, d14, [sp, #-160]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	sub	sp, sp, #592
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	stp	d0, d1, [sp, #392]
	adrp	x8, #2117632
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #2490368
	ldr	x1, [x8, #2840]  // sel stage
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1c83a0
	adrp	x8, #2473984
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c83a0
	adrp	x8, #2473984
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x22
	bl	imp_objc_msgSend
	nop
	ldr	d14, #625832
	fcmp	d0, d14
	b.mi	L1c83a0
	fmov	d0, xzr
	fmaxnm	d0, d9, d0
	fmov	d1, #1.00000000
	fmin	d9, d0, d1
	adrp	x8, #4722688
	ldr	x8, [x8, #2544]
	cbnz	x8, L1c7a20
	adrp	x8, #1339392
	add	x8, x8, #792
	ldp	q0, q1, [x8]
	stp	q0, q1, [x29, #-192]
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x20, x0
	sub	x1, x29, #192
	bl	imp_CGColorCreate
	adrp	x8, #4722688
	str	x0, [x8, #2544]
	mov	x0, x20
	bl	imp_CGColorSpaceRelease
L1c7a20:
	adrp	x8, #2490368
	ldr	x1, [x8, #2800]  // sel konatas
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2469888
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2469888
	ldr	x1, [x8, #2984]  // sel layer
	str	x1, [sp, #376]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, #6.00000000
	fmul	d0, d9, d0
	fcvtas	x19, d0
	adrp	x8, #2494464
	ldr	x0, [x8, #2784]
	adrp	x8, #2469888
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]
	adrp	x20, #2494464
	ldr	x0, [x20, #2856]
	adrp	x8, #2473984
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	adrp	x8, #2473984
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	cmn	w19, #5
	b.lt	L1c8310
	mov	w23, #0
	nop
	ldr	d0, #625524
	nop
	ldr	d1, #625500
	fmul	d2, d9, d0
	adrp	x8, #2469888
	ldr	x8, [x8, #4088]  // sel setName:
	str	x8, [sp, #352]
	fadd	d1, d2, d1
	str	d1, [sp, #344]
	adrp	x8, #2469888
	ldr	x9, [x8, #2976]  // sel setBackgroundColor:
	adrp	x8, #2478080
	ldr	x8, [x8, #1168]  // sel setBounds:
	stp	x8, x9, [sp, #328]
	adrp	x8, #2469888
	ldr	x9, [x8, #2992]  // sel setCornerRadius:
	adrp	x8, #2482176
	ldr	x8, [x8, #3552]  // sel setOpacity:
	stp	x8, x9, [sp, #312]
	nop
	ldr	d1, #920412
	fmul	d3, d8, d1
	nop
	ldr	d1, #625648
	fmul	d1, d8, d1
	fsub	d1, d1, d3
	stp	d1, d3, [sp, #296]
	adrp	x8, #2482176
	ldr	x9, [x8, #3648]  // sel setPosition:
	adrp	x8, #2478080
	ldr	x8, [x8, #208]  // sel superlayer
	stp	x8, x9, [sp, #280]
	adrp	x8, #2473984
	ldr	x9, [x8]  // sel addSublayer:
	adrp	x8, #2486272
	ldr	x8, [x8, #384]  // sel insertSublayer:below:
	stp	x8, x9, [sp, #8]
	fadd	d15, d9, d0
	adrp	x8, #2473984
	ldr	x9, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x8, #2482176
	ldr	x8, [x8, #3800]  // sel valueWithCGPoint:
	stp	x8, x9, [sp, #264]
	adrp	x8, #2478080
	ldr	x9, [x8, #728]  // sel setFromValue:
	nop
	ldr	x8, [x8, #736]
	stp	x8, x9, [sp, #248]
	adrp	x8, #2482176
	ldr	x9, [x8, #3256]  // sel functionWithControlPoints::::
	adrp	x8, #2478080
	ldr	x8, [x8, #3088]  // sel setTimingFunction:
	stp	x8, x9, [sp, #232]
	adrp	x8, #2469888
	ldr	x8, [x8, #2744]  // sel numberWithDouble:
	str	x8, [sp, #224]
	nop
	ldr	d0, #627752
	fadd	d0, d2, d0
	str	d0, [sp, #216]
	adrp	x8, #2469888
	ldr	x8, [x8, #2736]  // sel numberWithInt:
	str	x8, [sp, #208]
	fmov	d0, #0.25000000
	fmul	d0, d9, d0
	nop
	ldr	d1, #625252
	fadd	d0, d0, d1
	stp	d0, d1, [sp, #192]
	adrp	x8, #2469888
	ldr	x9, [x8, #2768]  // sel arrayWithObjects:count:
	adrp	x8, #2478080
	ldr	x8, [x8]  // sel setValues:
	stp	x8, x9, [sp, #176]
	adrp	x8, #2482176
	ldr	x8, [x8, #3312]  // sel setKeyTimes:
	str	x8, [sp, #168]
	adrp	x8, #2482176
	adrp	x9, #2482176
	adrp	x10, #2478080
	adrp	x11, #2478080
	adrp	x12, #2478080
	adrp	x13, #2478080
	add	w14, w19, #5
	bic	w14, w14, w14, asr #31
	add	w14, w14, #1
	str	w14, [sp, #164]
	nop
	ldr	d11, #920308
	nop
	ldr	d0, #627700
	str	d0, [sp, #152]
	nop
	ldr	d0, #625408
	str	d0, [sp, #144]
	adrp	x14, #1302528
	ldr	d0, [x14, #3376]
	str	d0, [sp, #136]
	nop
	ldr	d0, #626464
	str	d0, [sp, #128]
	adrp	x14, #1302528
	ldr	s0, [x14, #3512]
	str	s0, [sp, #124]
	nop
	ldr	s0, [x14, #3516]
	str	s0, [sp, #120]
	nop
	ldr	s0, #625884
	str	s0, [sp, #116]
	nop
	ldr	d0, #626432
	str	d0, [sp, #104]
	adrp	x14, #1302528
	ldr	d0, [x14, #3384]
	str	d0, [sp, #96]
	nop
	ldr	x15, [x8, #3264]
	ldr	x8, [x9, #3272]
	stp	x8, x15, [sp, #80]
	ldr	d0, #625076
	str	d0, [sp, #72]
	adrp	x8, #2117632
	ldr	x8, [x8, #904]
	ldr	x9, [x10, #8]
	ldr	x8, [x8]
	stp	x8, x9, [sp, #56]
	ldr	x9, [x11, #752]
	ldr	x8, [x12, #744]
	stp	x8, x9, [sp, #40]
	ldr	x9, [x13, #24]
	adrp	x8, #2469888
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #24]
	adrp	x25, #2273280  // str "cld.dust"
	add	x25, x25, #3200
	stp	x24, x22, [sp, #360]
	ldr	x28, [sp, #208]
L1c7d0c:
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d11
	fmul	d0, d0, d14
	fadd	d0, d0, d14
	fmul	d0, d0, d8
	ldr	d1, [sp, #344]
	fmul	d9, d1, d0
	adrp	x8, #2494464
	ldr	x0, [x8, #3496]
	ldr	x19, [sp, #376]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #352]
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #4722688
	ldr	x2, [x8, #2544]
	mov	x0, x20
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	fadd	d2, d9, d9
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	ldr	x1, [sp, #328]
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #320]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	fmov	s0, wzr
	mov	x0, x20
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d11
	ldr	d1, [sp, #296]
	fmul	d0, d1, d0
	ldr	d1, [sp, #304]
	fadd	d0, d1, d0
	ldr	d1, [sp, #392]
	fadd	d12, d0, d1
	ldr	d0, [sp, #152]
	fmul	d0, d9, d0
	ldr	d1, [sp, #400]
	fadd	d9, d1, d0
	mov	x0, x20
	ldr	x1, [sp, #288]
	mov	v0.16b, v12.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x25, x26
	b.eq	L1c7e64
	ldr	x1, [sp, #16]
	mov	x2, x20
	bl	imp_objc_msgSend
	b	L1c7e74
L1c7e64:
	ldr	x1, [sp, #8]
	mov	x2, x20
	mov	x3, x24
	bl	imp_objc_msgSend
L1c7e74:
	mov	x0, x21
	bl	imp_objc_release
	tst	w23, #0x1
	mov	w8, #-1
	cneg	w8, w8, ne
	scvtf	d0, w8
	fmul	d10, d0, d8
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d11
	ldr	d1, [sp, #200]
	fmul	d0, d0, d1
	ldr	d1, [sp, #144]
	fadd	d0, d0, d1
	fmul	d0, d10, d0
	fmul	d0, d15, d0
	fadd	d10, d12, d0
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d11
	ldr	d1, [sp, #136]
	fmul	d0, d0, d1
	ldr	d1, [sp, #128]
	fadd	d0, d0, d1
	fmul	d0, d0, d8
	fmul	d0, d15, d0
	fsub	d13, d9, d0
	adrp	x25, #2494464
	ldr	x0, [x25, #3480]
	ldr	x19, [sp, #272]
	mov	x1, x19
	adrp	x2, #2273280  // str "position"
	add	x2, x2, #3168
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x26, #2494464
	ldr	x0, [x26, #3360]
	ldr	x22, [sp, #264]
	mov	x1, x22
	mov	v0.16b, v12.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	ldr	x24, [sp, #256]
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #3360]
	mov	x1, x22
	mov	v0.16b, v10.16b
	mov	v1.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	str	x27, [sp, #416]
	ldr	x22, [sp, #248]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2494464
	ldr	x0, [x8, #3704]
	ldr	x1, [sp, #240]
	ldp	s1, s0, [sp, #120]
	ldr	s2, [sp, #116]
	fmov	s3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	ldr	x1, [sp, #232]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x25, #3480]
	mov	x1, x19
	adrp	x2, #2273280  // str "transform.scale"
	add	x2, x2, #2912
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	nop
	ldr	x0, [x26, #2576]
	str	w23, [sp, #428]
	ldr	x23, [sp, #224]
	mov	x1, x23
	fmov	d0, #0.50000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	str	x25, [sp, #408]
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #2576]
	mov	x1, x23
	ldr	d0, [sp, #216]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2490368
	ldr	x0, [x8, #3384]
	mov	x1, x19
	adrp	x2, #2269184  // str "opacity"
	add	x2, x2, #2784
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x26, #2576]
	mov	x1, x28
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-216]
	ldr	x0, [x26, #2576]
	mov	x1, x23
	ldr	d0, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-208]
	ldr	x0, [x26, #2576]
	mov	x1, x28
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-200]
	adrp	x8, #2490368
	ldr	x0, [x8, #2592]
	sub	x2, x29, #216
	ldr	x25, [sp, #184]
	mov	x1, x25
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x27
	ldr	x1, [sp, #176]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #2576]
	mov	x1, x28
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-240]
	ldr	x0, [x26, #2576]
	mov	x1, x23
	ldr	w23, [sp, #428]
	ldr	d0, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-232]
	ldr	x0, [x26, #2576]
	mov	x1, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stur	x0, [x29, #-224]
	nop
	ldr	x0, [x26, #2592]
	sub	x2, x29, #240
	mov	x1, x25
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x27
	ldr	x1, [sp, #168]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2490368
	ldr	x0, [x8, #4016]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldp	x24, x22, [sp, #408]
	stp	x22, x24, [sp, #472]
	str	x27, [sp, #488]
	ldr	x0, [x26, #2592]
	add	x2, sp, #472
	mov	x1, x25
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	ldr	x1, [sp, #80]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d11
	ldr	d1, [sp, #96]
	fmul	d0, d0, d1
	ldr	d1, [sp, #72]
	fadd	d0, d0, d1
	mov	x0, x21
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x0, x21
	ldp	x1, x2, [sp, #48]
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #40]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #32]
	mov	x2, x21
	adrp	x25, #2269184  // str "cld.dust"
	add	x25, x25, #3200
	mov	x3, x25
	bl	imp_objc_msgSend
	ldr	x0, [sp, #384]
	ldr	x1, [sp, #24]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	w23, w23, #1
	ldr	w8, [sp, #164]
	cmp	w8, w23
	ldp	x24, x22, [sp, #360]
	b.ne	L1c7d0c
L1c8310:
	adrp	x8, #2490368
	ldr	x0, [x8, #2856]
	adrp	x8, #2469888
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, #0
	mov	w1, #2048
	movk	w1, #12207, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #2113536
	ldr	x8, [x8, #768]
	str	x8, [sp, #432]
	nop
	ldr	d0, #623352
	adr	x8, #168
	nop
	str	d0, [sp, #440]
	adrp	x9, #2113536
	add	x9, x9, #2368
	stp	x8, x9, [sp, #448]
	ldr	x0, [sp, #384]
	str	x0, [sp, #464]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x1, #2113536
	ldr	x1, [x1, #808]
	add	x2, sp, #432
	mov	x0, x20
	bl	imp_dispatch_after
	ldr	x0, [sp, #464]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L1c83a0:
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2113536
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c83f0
	add	sp, sp, #592
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #160
	ret
L1c83f0:
	bl	imp___stack_chk_fail

// @function 1c8504 CLDKonataDirector -hop:height:run: v40@0:8@16d24d32
CLDKonataDirector_hop_height_run__1c8504:
	stp	d11, d10, [sp, #-64]!
	stp	d9, d8, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #2840]  // sel stage
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2465792
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	v10.16b, v2.16b
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2486272
	ldr	x1, [x8, #3048]  // sel face
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	adrp	x8, #2486272
	ldr	x20, [x8, #3056]  // sel x
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	nop
	ldr	d1, #623008
	fmul	d1, d10, d1
	fcmp	d0, d1
	b.pl	L1c85a8
	fmov	d10, #1.00000000
	b	L1c85e4
L1c85a8:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	nop
	ldr	d1, #624144
	fmul	d1, d10, d1
	fcmp	d0, d1
	b.le	L1c85d0
	fmov	d10, #-1.00000000
	b	L1c85e4
L1c85d0:
	mov	w0, #10
	bl	imp_arc4random_uniform
	fneg	d0, d11
	cmp	w0, #3
	fcsel	d10, d0, d11, lo
L1c85e4:
	adrp	x8, #2478080
	ldr	x1, [x8, #3240]  // sel speed
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1298432
	ldr	d1, [x8, #3392]
	fmul	d0, d0, d1
	fadd	d1, d0, d0
	fmul	d1, d1, d9
	fsqrt	d1, d1
	fadd	d2, d1, d1
	fdiv	d9, d2, d0
	fneg	d0, d1
	adrp	x8, #2486272
	ldr	x1, [x8, #3064]  // sel setVy:
	mov	x0, x19
	bl	imp_objc_msgSend
	fmul	d0, d10, d8
	nop
	ldr	d1, #622656
	fmax	d1, d9, d1
	fdiv	d0, d0, d1
	adrp	x8, #2486272
	ldr	x1, [x8, #3072]  // sel setVx:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2486272
	ldr	x1, [x8, #2888]  // sel setFace:
	mov	x0, x19
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #2469888
	ldr	x1, [x8, #3176]  // sel setState:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #64
	b	imp_objc_release

// @function 1c868c CLDKonataDirector -step: v24@0:8@16
CLDKonataDirector_step__1c868c:
	stp	d15, d14, [sp, #-160]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	sub	sp, sp, #1104
	mov	x21, x0
	adrp	x8, #2113536
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x8, #2486272
	ldr	x19, [x8, #3080]  // sel last
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	adrp	x22, #622592
	b.le	L1c8714
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	fsub	d0, d8, d0
	ldr	d1, [x22, #1648]
	fminnm	d9, d0, d1
	b	L1c871c
L1c8714:
	nop
	ldr	d9, #625096
L1c871c:
	adrp	x8, #2486272
	ldr	x1, [x8, #3040]  // sel setLast:
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2486272
	ldr	x1, [x8, #2840]  // sel stage
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2465792
	ldr	x19, [x8, #3008]  // sel bounds
	mov	x1, x19
	bl	imp_objc_msgSend
	str	d2, [sp, #320]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	str	d3, [sp, #248]
	adrp	x8, #2486272
	ldr	x1, [x8, #2968]  // sel ground
	mov	x0, x20
	bl	imp_objc_msgSend
	str	d0, [sp, #336]
	bl	sub_1bf2cc
	mov	x19, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #3416]  // sel floating
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x24, #2486272
	adrp	x23, #2465792
	cmp	w19, w0
	str	x21, [sp, #152]
	str	d8, [sp, #304]
	str	x20, [sp, #8]
	b.eq	L1c89a4
	adrp	x8, #2478080
	ldr	x1, [x8, #3424]  // sel setFloating:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #800]
	stp	q0, q0, [sp, #768]
	ldr	x1, [x24, #2800]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [x23, #2776]
	add	x2, sp, #768
	add	x3, sp, #960
	str	x1, [sp, #496]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c898c
	mov	x22, x0
	ldr	x8, [sp, #784]
	ldr	x21, [x8]
	nop
	ldr	d8, #917276
	nop
	ldr	d10, #623900
	nop
	ldr	d13, #917988
	nop
	ldr	d14, #624804
	fmov	d12, #-3.00000000
L1c883c:
	mov	x25, #0
	adrp	x8, #2469888
	ldr	x23, [x8, #1400]  // sel state
	nop
	ldr	x24, [x8, #3176]
	adrp	x8, #2486272
	ldr	x8, [x8, #3072]  // sel setVx:
	str	x8, [sp, #504]
	adrp	x8, #2486272
	ldr	x26, [x8, #3064]  // sel setVy:
	adrp	x8, #2469888
	ldr	x27, [x8, #2200]  // sel setSpin:
L1c886c:
	ldr	x8, [sp, #784]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1c8884
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1c8884:
	ldr	x8, [sp, #776]
	ldr	x28, [x8, x25, lsl #3]
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.eq	L1c8960
	cbz	w19, L1c893c
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d8
	fmul	d0, d0, d10
	fmov	d1, xzr
	fadd	d11, d0, d1
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d8
	fmul	d0, d0, d13
	fadd	d15, d0, d14
	mov	v0.16b, v11.16b
	bl	imp___sincos_stret
	mov	v11.16b, v0.16b
	fmul	d0, d1, d15
	mov	x0, x28
	ldr	x1, [sp, #504]
	bl	imp_objc_msgSend
	fmul	d0, d11, d15
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d8
	fmov	d1, #6.00000000
	fmul	d0, d0, d1
	fadd	d0, d0, d12
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x24
	mov	w2, #4
	b	L1c895c
L1c893c:
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.ne	L1c8960
	mov	x0, x28
	mov	x1, x24
	mov	w2, #3
L1c895c:
	bl	imp_objc_msgSend
L1c8960:
	add	x25, x25, #1
	cmp	x25, x22
	b.lo	L1c886c
	add	x2, sp, #768
	add	x3, sp, #960
	mov	x0, x20
	ldr	x1, [sp, #496]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L1c883c
L1c898c:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [sp, #8]
	adrp	x22, #622592
	adrp	x23, #2465792
	adrp	x24, #2486272
L1c89a4:
	cbz	w19, L1c89b8
	bl	sub_1bf320
	mov	v8.16b, v0.16b
	mov	v15.16b, v1.16b
	b	L1c89c4
L1c89b8:
	adrp	x8, #2113536
	ldr	x8, [x8, #152]
	ldp	d8, d15, [x8]
L1c89c4:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #736]
	stp	q0, q0, [sp, #704]
	ldr	x1, [x24, #2800]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x1, [x23, #2776]
	add	x2, sp, #704
	add	x3, sp, #832
	str	x0, [sp, #328]
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #440]
	cbz	x0, L1c9a60
	ldr	x8, [sp, #720]
	ldr	x8, [x8]
	str	x8, [sp, #392]
	fmov	d0, #4.00000000
	fmul	d0, d9, d0
	fmov	d13, #1.00000000
	fmin	d0, d0, d13
	fsub	d0, d13, d0
	str	d0, [sp, #192]
	nop
	ldr	d0, #621600
	mov	v1.16b, v9.16b
	bl	imp_pow
	str	d0, [sp, #184]
	fmul	d2, d9, d8
	fmul	d0, d9, d15
	stp	d0, d2, [sp, #168]
	nop
	ldr	d0, #621520
	str	d0, [sp, #48]
	mov	v1.16b, v9.16b
	bl	imp_pow
	str	d0, [sp, #160]
	fmov	d0, #6.00000000
	fmul	d0, d9, d0
	fmin	d0, d0, d13
	fsub	d0, d13, d0
	str	d0, [sp, #144]
	adrp	x8, #1298432
	ldr	d0, [x8, #3448]
	str	d0, [sp, #368]
	nop
	ldr	d0, [x8, #3152]
	str	d0, [sp, #360]
	ldr	d0, [x22, #1648]
	str	d0, [sp, #312]
	nop
	ldr	d12, #621884
	nop
	ldr	d14, #621492
	nop
	ldr	d0, #916620
	str	d0, [sp, #136]
	adrp	x8, #1298432
	ldr	d0, [x8, #3440]
	str	d0, [sp, #40]
	nop
	ldr	d0, #623780
	str	d0, [sp, #32]
	adrp	x8, #1298432
	ldr	d0, [x8, #3392]
	str	d0, [sp, #296]
	nop
	ldr	d0, #623204
	str	d0, [sp, #24]
	nop
	ldr	d0, #621696
	str	d0, [sp, #264]
	nop
	ldr	d0, #624292
	str	d0, [sp, #240]
	str	d12, [sp, #96]
L1c8b00:
	mov	x20, #0
	adrp	x8, #2486272
	ldr	x24, [x8, #2928]  // sel side
	adrp	x8, #2478080
	ldr	x8, [x8, #3240]  // sel speed
	str	x8, [sp, #472]
	adrp	x8, #2469888
	ldr	x26, [x8, #1400]  // sel state
	adrp	x8, #2486272
	ldr	x9, [x8, #3232]  // sel lean
	nop
	ldr	x8, [x8, #3240]
	stp	x8, x9, [sp, #224]
	adrp	x8, #2486272
	ldr	x8, [x8, #3248]  // sel grabAt
	str	x8, [sp, #216]
	adrp	x8, #2486272
	ldr	x9, [x8, #3192]  // sel setTilt:
	nop
	ldr	x8, [x8, #3160]
	str	x8, [sp, #448]
	adrp	x8, #2486272
	ldr	x8, [x8, #3072]  // sel setVx:
	stp	x8, x9, [sp, #344]
	adrp	x8, #2486272
	ldr	x8, [x8, #3152]  // sel vy
	str	x8, [sp, #496]
	adrp	x8, #2486272
	ldr	x8, [x8, #3064]  // sel setVy:
	str	x8, [sp, #376]
	adrp	x8, #2486272
	ldr	x21, [x8, #3056]  // sel x
	nop
	ldr	x8, [x8, #3008]
	str	x8, [sp, #400]
	adrp	x8, #2478080
	ldr	x28, [x8, #3640]  // sel y
	nop
	ldr	x8, [x8, #3528]
	str	x8, [sp, #432]
	adrp	x8, #2486272
	ldr	x9, [x8, #2352]  // sel spin
	adrp	x8, #2469888
	ldr	x8, [x8, #2200]  // sel setSpin:
	stp	x8, x9, [sp, #272]
	adrp	x8, #2486272
	ldr	x8, [x8, #3184]  // sel tilt
	str	x8, [sp, #504]
	adrp	x8, #2486272
	ldr	x8, [x8, #3168]  // sel flipLeft
	str	x8, [sp, #384]
	adrp	x8, #2486272
	ldr	x8, [x8, #3176]  // sel flipRate
	str	x8, [sp, #208]
	adrp	x8, #2486272
	ldr	x8, [x8, #3128]  // sel setFlipLeft:
	str	x8, [sp, #256]
	adrp	x8, #2486272
	ldr	x9, [x8, #3048]  // sel face
	nop
	ldr	x8, [x8, #2888]
	str	x8, [sp, #288]
	adrp	x8, #2486272
	ldr	x10, [x8, #3200]  // sel dustAt:ground:power:side:
	nop
	ldr	x8, [x8, #3208]
	str	x8, [sp, #464]
	adrp	x8, #2486272
	ldr	x25, [x8, #3216]  // sel wqv
	nop
	ldr	x8, [x8, #3224]
	stp	x8, x9, [sp, #480]
	adrp	x8, #2469888
	ldr	x8, [x8, #3176]  // sel setState:
	stp	x8, x10, [sp, #80]
	adrp	x8, #2486272
	ldr	x9, [x8, #3016]  // sel setWakeAt:
	nop
	ldr	x8, [x8, #3088]
	str	x8, [sp, #200]
	adrp	x8, #2486272
	ldr	x8, [x8, #3144]  // sel hopMin
	stp	x8, x9, [sp, #64]
	adrp	x8, #2486272
	ldr	x9, [x8, #3096]  // sel hopMax
	nop
	ldr	x8, [x8, #3104]
	stp	x8, x9, [sp, #120]
	adrp	x8, #2486272
	ldr	x9, [x8, #3112]  // sel runMax
	nop
	ldr	x8, [x8, #3120]
	stp	x8, x9, [sp, #104]
	adrp	x8, #2486272
	ldr	x8, [x8, #3136]  // sel setFlipRate:
	str	x8, [sp, #56]
	adrp	x8, #2486272
	ldr	x22, [x8, #3256]  // sel q
	nop
	ldr	x27, [x8, #3264]
	nop
	ldr	x8, [x8, #3272]
	str	x8, [sp, #456]
	adrp	x8, #2465792
	ldr	x9, [x8, #3712]  // sel setTransform:
	nop
	ldr	x8, [x8, #2984]
	stp	x8, x9, [sp, #416]
	adrp	x8, #2478080
	ldr	x8, [x8, #3648]  // sel setPosition:
	str	x8, [sp, #408]
L1c8cbc:
	ldr	x8, [sp, #720]
	ldr	x8, [x8]
	ldr	x9, [sp, #392]
	cmp	x8, x9
	b.eq	L1c8cd8
	ldr	x0, [sp, #328]
	bl	imp_objc_enumerationMutation
L1c8cd8:
	ldr	x8, [sp, #712]
	ldr	x19, [x8, x20, lsl #3]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v15.16b, v0.16b
	mov	x0, x19
	ldr	x1, [sp, #472]
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	fmov	d10, xzr
	cmp	x0, #4
	b.hi	L1c9778
	fmov	d0, #0.50000000
	fmul	d15, d15, d0
	adrp	x10, #1298432
	add	x10, x10, #3632
	adr	x8, #16
	ldrh	w9, [x10, x0, lsl #1]
	add	x8, x8, x9, lsl #2
	br	x8
	ldr	d0, [sp, #296]
	fmul	d0, d11, d0
	fmul	d8, d9, d0
	mov	x0, x19
	ldr	x23, [sp, #496]
	mov	x1, x23
	bl	imp_objc_msgSend
	fadd	d0, d8, d0
	mov	x0, x19
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	fmul	d8, d9, d0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fadd	d0, d8, d0
	mov	x0, x19
	ldr	x1, [sp, #400]
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	fmul	d8, d9, d0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	fadd	d0, d8, d0
	mov	x0, x19
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #384]
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	ldr	d10, [sp, #264]
	b.le	L1c8e7c
	mov	x0, x19
	ldr	x23, [sp, #384]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x19
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	fmul	d0, d9, d0
	fcmp	d11, d0
	fcsel	d8, d11, d0, mi
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	fsub	d0, d0, d8
	mov	x0, x19
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #488]
	bl	imp_objc_msgSend
	fneg	d1, d8
	fcmp	d0, #0.0
	fcsel	d8, d8, d1, ge
	mov	x0, x19
	ldr	x1, [sp, #504]
	bl	imp_objc_msgSend
	fadd	d0, d0, d8
	mov	x0, x19
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	ldr	d10, [sp, #240]
	b.hi	L1c8e7c
	fmov	d0, xzr
	mov	x0, x19
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
	ldr	d10, [sp, #240]
L1c8e7c:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d1, #2.00000000
	fadd	d11, d15, d1
	fcmp	d0, d11
	b.pl	L1c8ef8
	mov	x0, x19
	bl	sub_1c9abc
	mov	x0, x19
	ldr	x1, [sp, #400]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	fabs	d8, d0
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #3
	fmov	d0, #0.50000000
	fcsel	d0, d0, d13, eq
	fmul	d0, d8, d0
	mov	x0, x19
	ldr	x1, [sp, #344]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #288]
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
L1c8ef8:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d1, [sp, #320]
	fsub	d1, d1, d15
	fmov	d2, #-2.00000000
	fadd	d11, d1, d2
	fcmp	d0, d11
	b.le	L1c8f80
	mov	x0, x19
	bl	sub_1c9abc
	mov	x0, x19
	ldr	x1, [sp, #400]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	fabs	d0, d0
	fneg	d8, d0
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #3
	fmov	d0, #0.50000000
	fcsel	d0, d0, d13, eq
	fmul	d0, d0, d8
	mov	x0, x19
	ldr	x1, [sp, #344]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #288]
	fmov	d0, #-1.00000000
	bl	imp_objc_msgSend
L1c8f80:
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	fmov	d1, #8.00000000
	fadd	d0, d0, d1
	fcmp	d11, d0
	b.pl	L1c8ff0
	mov	x0, x19
	ldr	x1, [sp, #496]
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.pl	L1c8ff0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	fmov	d1, #8.00000000
	fadd	d0, d0, d1
	mov	x0, x19
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	fmov	d0, xzr
	mov	x0, x19
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
L1c8ff0:
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	ldr	d1, [sp, #336]
	fcmp	d0, d1
	b.lt	L1c9778
	mov	x0, x19
	ldr	x1, [sp, #496]
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.le	L1c9778
	mov	x0, x19
	ldr	x1, [sp, #496]
	bl	imp_objc_msgSend
	mov	v15.16b, v0.16b
	mov	x0, x19
	ldr	x1, [sp, #432]
	ldr	d0, [sp, #336]
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L1c94e0
	nop
	ldr	d0, #622724
	b	L1c94e8
	mov	x0, x19
	ldr	x23, [sp, #448]
	mov	x1, x23
	bl	imp_objc_msgSend
	ldp	d1, d8, [sp, #176]
	fadd	d0, d1, d0
	fmul	d0, d8, d0
	mov	x0, x19
	ldr	x1, [sp, #344]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #496]
	bl	imp_objc_msgSend
	ldr	d1, [sp, #168]
	fadd	d0, d1, d0
	fmul	d0, d8, d0
	mov	x0, x19
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	fmul	d8, d9, d0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fadd	d0, d8, d0
	mov	x0, x19
	ldr	x1, [sp, #400]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #496]
	bl	imp_objc_msgSend
	fmul	d8, d9, d0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	fadd	d0, d8, d0
	mov	x0, x19
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fcmp	d0, d15
	b.pl	L1c9170
	mov	x0, x19
	bl	sub_1c9abc
	mov	x0, x19
	ldr	x1, [sp, #400]
	mov	v0.16b, v15.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	fabs	d0, d0
	fmul	d0, d0, d12
	mov	x0, x19
	ldr	x1, [sp, #344]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	nop
	ldr	d1, #622852
	fmul	d0, d0, d1
	mov	x0, x19
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
L1c9170:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d1, [sp, #320]
	fsub	d11, d1, d15
	fcmp	d0, d11
	b.le	L1c91f0
	mov	x0, x19
	bl	sub_1c9abc
	mov	x0, x19
	ldr	x1, [sp, #400]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	fabs	d0, d0
	adrp	x8, #1294336
	ldr	d1, [x8, #3248]
	fmul	d0, d0, d1
	mov	x0, x19
	ldr	x1, [sp, #344]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	nop
	ldr	d1, #622724
	fmul	d0, d0, d1
	mov	x0, x19
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
L1c91f0:
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d8, d0
	b.pl	L1c924c
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #496]
	bl	imp_objc_msgSend
	fabs	d0, d0
	fmul	d0, d0, d12
	mov	x0, x19
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
L1c924c:
	mov	x23, x24
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	ldr	d1, [sp, #248]
	fcmp	d0, d1
	b.le	L1c92a0
	mov	x0, x19
	ldr	x1, [sp, #432]
	ldr	d0, [sp, #248]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #496]
	bl	imp_objc_msgSend
	fabs	d0, d0
	adrp	x8, #1294336
	ldr	d1, [x8, #3248]
	fmul	d0, d0, d1
	mov	x0, x19
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
L1c92a0:
	mov	x0, x19
	ldr	x24, [sp, #280]
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	d1, [sp, #160]
	fmul	d0, d1, d0
	mov	x0, x19
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	fmul	d8, d9, d0
	mov	x0, x19
	ldr	x1, [sp, #504]
	bl	imp_objc_msgSend
	fadd	d0, d8, d0
	mov	x0, x19
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
	mov	x24, x23
	b	L1c9778
	mov	x0, x19
	ldr	x1, [sp, #432]
	ldr	d0, [sp, #336]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	ldr	d1, [sp, #304]
	fcmp	d1, d0
	b.lt	L1c9778
	mov	v12.16b, v14.16b
	mov	w0, #100
	bl	imp_arc4random_uniform
	cmp	w0, #17
	b.hi	L1c963c
	mov	x0, x19
	ldr	x23, [sp, #128]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	ldr	d14, [sp, #136]
	fdiv	d0, d0, d14
	ldr	d1, [sp, #40]
	fmul	d0, d0, d1
	ldr	d1, [sp, #32]
	fadd	d0, d0, d1
	fmul	d8, d11, d0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	d1, [sp, #336]
	fsub	d0, d1, d0
	mov	x8, #-4592545720011063296
	fmov	d1, x8
	fadd	d0, d0, d1
	fcmp	d11, d0
	fcsel	d0, d0, d11, mi
	fcmp	d8, d0
	fcsel	d11, d8, d0, mi
	mov	x0, x19
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	v15.16b, v0.16b
	mov	x0, x19
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	fsub	d8, d0, d15
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d14
	fmul	d0, d8, d0
	fadd	d0, d15, d0
	mov	v14.16b, v12.16b
	fmul	d1, d0, d12
	ldr	x0, [sp, #152]
	ldr	x1, [sp, #104]
	mov	x2, x19
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #472]
	bl	imp_objc_msgSend
	ldr	d1, [sp, #296]
	fmul	d0, d0, d1
	fadd	d1, d0, d0
	fmul	d1, d11, d1
	fsqrt	d1, d1
	fadd	d1, d1, d1
	fdiv	d8, d1, d0
	mov	x0, x19
	ldr	x1, [sp, #256]
	ldr	d11, [sp, #24]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	ldr	d0, [sp, #48]
	fmul	d0, d8, d0
	fmov	d1, #0.25000000
	fmaxnm	d0, d0, d1
	fdiv	d0, d11, d0
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	b	L1c96c8
	mov	x0, x19
	ldr	x23, [sp, #232]
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	d1, [sp, #192]
	fmul	d0, d1, d0
	mov	x0, x19
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	ldr	d1, [sp, #304]
	fsub	d0, d1, d0
	fmov	d1, #5.50000000
	fmul	d0, d0, d1
	bl	imp_sin
	nop
	ldr	d1, #619172
	fmul	d0, d0, d1
	fadd	d0, d8, d0
	mov	x0, x19
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
	nop
	ldr	d10, #913968
	b	L1c9778
L1c94e0:
	nop
	ldr	d0, #914708
L1c94e8:
	fcmp	d15, d0
	b.le	L1c9540
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	adrp	x8, #1294336
	ldr	d0, [x8, #3400]
	fadd	d0, d15, d0
	mov	x8, #4654751689864118272
	fmov	d1, x8
	fdiv	d8, d0, d1
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v3.16b, v0.16b
	ldr	x0, [sp, #152]
	ldr	x1, [sp, #88]
	mov	v0.16b, v11.16b
	ldr	d1, [sp, #336]
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
L1c9540:
	mov	x0, x19
	ldr	x1, [sp, #384]
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.le	L1c9574
	fmov	d0, xzr
	mov	x0, x19
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	fmov	d0, xzr
	mov	x0, x19
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
L1c9574:
	nop
	ldr	d0, #995480
	fdiv	d0, d15, d0
	nop
	ldr	d1, #620052
	fadd	d0, d0, d1
	nop
	ldr	d1, #620112
	fmin	d0, d0, d1
	mov	x0, x19
	ldr	x1, [sp, #464]
	bl	imp_objc_msgSend
	adrp	x8, #1294336
	ldr	d0, [x8, #3408]
	fcmp	d15, d0
	b.le	L1c95e4
	mov	x8, #4645744490609377280
	fmov	d0, x8
	fdiv	d0, d15, d0
	fmov	d1, #5.00000000
	fmin	d8, d0, d1
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fsub	d0, d0, d8
	mov	x0, x19
	ldr	x1, [sp, #480]
	bl	imp_objc_msgSend
L1c95e4:
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	nop
	ldr	d0, #621180
	fcmp	d15, d0
	b.le	L1c96d0
	cmp	x0, #3
	b.ne	L1c96d0
	adrp	x8, #1294336
	ldr	d0, [x8, #3432]
	fmul	d0, d15, d0
	mov	x0, x19
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	fmul	d0, d0, d14
	mov	x0, x19
	ldr	x1, [sp, #344]
	b	L1c9774
L1c963c:
	mov	x0, x19
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x19
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	fsub	d8, d0, d11
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	ldr	d14, [sp, #136]
	fdiv	d0, d0, d14
	fmul	d0, d8, d0
	fadd	d11, d11, d0
	mov	x0, x19
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	v15.16b, v0.16b
	mov	x0, x19
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	fsub	d8, d0, d15
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d14
	fmul	d0, d8, d0
	fadd	d1, d15, d0
	ldr	x0, [sp, #152]
	ldr	x1, [sp, #104]
	mov	x2, x19
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	v14.16b, v12.16b
L1c96c8:
	ldr	d12, [sp, #96]
	b	L1c9778
L1c96d0:
	fmov	d0, xzr
	mov	x0, x19
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	fmov	d0, xzr
	mov	x0, x19
	ldr	x1, [sp, #344]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #80]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	w0, #10
	bl	imp_arc4random_uniform
	mov	x23, x0
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	ldr	d1, [sp, #136]
	fdiv	d0, d0, d1
	adrp	x8, #1294336
	ldr	d1, [x8, #3416]
	fmul	d1, d0, d1
	ldr	d2, [sp, #312]
	fadd	d1, d1, d2
	nop
	ldr	d2, [x8, #3424]
	fmul	d0, d0, d2
	nop
	ldr	d2, #618212
	fadd	d0, d0, d2
	cmp	w23, #8
	fcsel	d8, d1, d0, lo
	mov	x0, x19
	ldr	x1, [sp, #472]
	bl	imp_objc_msgSend
	fdiv	d0, d8, d0
	ldr	d1, [sp, #304]
	fadd	d0, d1, d0
	mov	x0, x19
	ldr	x1, [sp, #72]
L1c9774:
	bl	imp_objc_msgSend
L1c9778:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fsub	d8, d10, d0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d0, d10
	fmov	d0, #14.00000000
	fmov	d1, #9.00000000
	fcsel	d0, d1, d0, gt
	fmul	d0, d9, d0
	fmin	d0, d0, d13
	fmul	d8, d8, d0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fadd	d0, d0, d8
	mov	x0, x19
	ldr	x1, [sp, #464]
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.ne	L1c97f4
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.eq	L1c98c4
L1c97f4:
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	d1, [sp, #368]
	fmul	d8, d0, d1
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fmov	d1, #-13.00000000
	fmul	d0, d0, d1
	fadd	d0, d8, d0
	fmul	d8, d9, d0
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fadd	d0, d0, d8
	mov	x0, x19
	ldr	x1, [sp, #480]
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fmul	d8, d9, d0
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	fadd	d0, d0, d8
	mov	x0, x19
	ldr	x1, [sp, #456]
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	fabs	d0, d0
	ldr	d1, [sp, #360]
	fcmp	d0, d1
	b.pl	L1c98c4
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fabs	d0, d0
	ldr	d1, [sp, #312]
	fcmp	d0, d1
	b.pl	L1c98c4
	fmov	d0, xzr
	mov	x0, x19
	ldr	x1, [sp, #456]
	bl	imp_objc_msgSend
	fmov	d0, xzr
	mov	x0, x19
	ldr	x1, [sp, #480]
	bl	imp_objc_msgSend
L1c98c4:
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.eq	L1c9920
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.eq	L1c9920
	mov	x0, x19
	ldr	x1, [sp, #384]
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.hi	L1c9920
	mov	x0, x19
	ldr	x1, [sp, #504]
	bl	imp_objc_msgSend
	ldr	d1, [sp, #144]
	fmul	d0, d1, d0
	mov	x0, x19
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
L1c9920:
	mov	x0, x19
	ldr	x1, [sp, #504]
	bl	imp_objc_msgSend
	add	x8, sp, #656
	bl	imp_CGAffineTransformMakeRotation
	mov	x0, x19
	ldr	x1, [sp, #488]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fmul	d0, d0, d12
	fadd	d0, d0, d13
	fmul	d8, d8, d0
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	fsub	d0, d13, d0
	fmul	d8, d0, d8
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fsub	d10, d13, d0
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	fmul	d0, d0, d14
	fadd	d0, d0, d13
	fmul	d1, d10, d0
	ldp	q0, q2, [sp, #656]
	stp	q0, q2, [sp, #560]
	ldr	q0, [sp, #688]
	str	q0, [sp, #592]
	add	x8, sp, #608
	add	x0, sp, #560
	mov	v0.16b, v8.16b
	bl	imp_CGAffineTransformScale
	ldp	q1, q0, [sp, #624]
	stp	q1, q0, [sp, #672]
	ldr	q2, [sp, #608]
	str	q2, [sp, #656]
	stp	q2, q1, [sp, #512]
	str	q0, [sp, #544]
	add	x2, sp, #512
	mov	x0, x19
	ldr	x1, [sp, #424]
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x19
	ldr	x1, [sp, #416]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #408]
	mov	v0.16b, v8.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	add	x20, x20, #1
	ldr	x8, [sp, #440]
	cmp	x20, x8
	b.lo	L1c8cbc
	add	x2, sp, #704
	add	x3, sp, #832
	ldr	x0, [sp, #328]
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #440]
	cbnz	x0, L1c8b00
L1c9a60:
	ldr	x0, [sp, #328]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2109440
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c9ab8
	add	sp, sp, #1104
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #160
	ret
L1c9ab8:
	bl	imp___stack_chk_fail

// @function 1c9b40 CLDKonataDirector -tap: v24@0:8@16
CLDKonataDirector_tap__1c9b40:
	sub	sp, sp, #288
	stp	d9, d8, [sp, #176]
	stp	x28, x27, [sp, #192]
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2461696
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2490368
	ldr	x0, [x8, #592]
	adrp	x8, #2461696
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2461696
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L1ca744
	adrp	x8, #2482176
	ldr	x1, [x8, #2928]  // sel side
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	bl	sub_1c47fc
	mov	v8.16b, v0.16b
	fcvt	d0, s0
	nop
	ldr	d1, #617156
	fcmp	d0, d1
	b.ls	L1ca4f8
	fmov	d0, #1.00000000
	fmaxnm	d1, d9, d0
	mov	x8, #4633922541587529728
	fmov	d2, x8
	fdiv	d1, d2, d1
	nop
	ldr	d2, #617048
	fmaxnm	d1, d1, d2
	fmin	d0, d1, d0
	fcvt	s9, d0
	adrp	x8, #2486272
	ldr	x0, [x8, #2568]
	adrp	x8, #2461696
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2461696
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2330624  // str "konata.soundVary"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #1
	b.ne	L1c9c94
	mov	w0, #1000
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	nop
	ldr	d1, #617664
	fdiv	d0, d0, d1
	nop
	ldr	d1, #618452
	fmul	d0, d0, d1
	nop
	ldr	d1, #617600
	fadd	d0, d0, d1
	fcvt	d1, s9
	fmul	d0, d0, d1
	fcvt	s9, d0
L1c9c94:
	fmov	s0, #-1.00000000
	fadd	s0, s9, s0
	fabs	s0, s0
	fcvt	d0, s0
	nop
	ldr	d1, #912008
	fcmp	d0, d1
	b.mi	L1ca4f4
	adrp	x0, #2203648  // str "konata.sound"
	add	x0, x0, #2784
	bl	sub_1c42fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x26, #2486272
	adrp	x23, #2461696
	cbz	x0, L1c9cec
	ldr	x24, [x23, #3864]
	adrp	x8, #2465792
	ldr	x25, [x8, #2000]  // sel path
	mov	x28, x22
	b	L1c9e68
L1c9cec:
	str	x22, [sp, #40]
	adrp	x0, #2211840  // str "konata"
	add	x0, x0, #2656
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2465792
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	adrp	x2, #2330624  // str "builtin.mp3"
	add	x2, x2, #4000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x26, #2776]
	ldr	x24, [x23, #3864]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2465792
	ldr	x25, [x8, #2000]  // sel path
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2465792
	ldr	x26, [x8, #2008]  // sel fileExistsAtPath:
	mov	x0, x27
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x28
	mov	x28, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	tbnz	w23, #0, L1c9dec
	adrp	x8, #2486272
	ldr	x0, [x8, #2888]
	adrp	x8, #2469888
	ldr	x1, [x8, #3352]  // sel dataWithBytesNoCopy:length:freeWhenDone:
	adrp	x2, #1306624
	add	x2, x2, #3846
	mov	w3, #21358
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2465792
	ldr	x1, [x8, #1992]  // sel writeToURL:atomically:
	mov	x2, x28
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L1c9dec:
	adrp	x8, #2486272
	ldr	x0, [x8, #2776]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x23
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x28, xzr, ne
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	cbz	x22, L1ca050
	adrp	x26, #2486272
L1c9e68:
	ldr	x0, [x26, #2776]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2465792
	ldr	x1, [x8, #480]  // sel attributesOfItemAtPath:error:
	mov	x0, x23
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2465792
	ldr	x1, [x8, #488]  // sel fileModificationDate
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2486272
	ldr	x23, [x8, #2632]
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2465792
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x8, #2465792
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp, #8]
	str	x24, [sp]
	adrp	x2, #2330624  // str "%@|%f"
	add	x2, x2, #3936
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x23, #4714496
	ldr	x8, [x23, #2656]
	cbz	x8, L1c9f8c
	adrp	x8, #4714496
	ldr	x0, [x8, #2664]
	adrp	x8, #2461696
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, L1c9f8c
	ldr	x0, [x23, #2656]
	bl	imp_objc_retain
	mov	x23, x0
	b	L1ca1a8
L1c9f8c:
	str	x26, [sp, #40]
	adrp	x8, #2490368
	ldr	x0, [x8, #320]
	bl	imp_objc_alloc
	stur	xzr, [x29, #-112]
	adrp	x8, #2482176
	ldr	x1, [x8, #3912]  // sel initForReading:error:
	sub	x3, x29, #112
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x26, x0
	ldur	x0, [x29, #-112]
	bl	imp_objc_retain
	mov	x28, x0
	cbz	x26, L1ca048
	adrp	x8, #2461696
	ldr	x23, [x8, #2944]  // sel length
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	L1ca048
	stp	x25, x27, [sp, #24]
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x0, [sp, #16]
	adrp	x8, #2478080
	ldr	x24, [x8, #3792]  // sel processingFormat
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2473984
	ldr	x1, [x8, #3848]  // sel sampleRate
	bl	imp_objc_msgSend
	fcvtzs	x25, d0, #3
	mov	x0, x27
	bl	imp_objc_release
	ldr	x8, [sp, #16]
	cmp	x8, x25
	b.le	L1ca058
	mov	x23, #0
	ldp	x25, x27, [sp, #24]
	b	L1ca198
L1ca048:
	mov	x23, #0
	b	L1ca198
L1ca050:
	mov	x23, #0
	b	L1ca1b8
L1ca058:
	adrp	x8, #2486272
	ldr	x0, [x8, #328]
	bl	imp_objc_alloc
	mov	x25, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #2473984
	ldr	x1, [x8, #3800]  // sel initWithPCMFormat:frameCapacity:
	mov	x0, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	ldr	x27, [sp, #32]
	str	x25, [sp, #16]
	cbz	x25, L1ca128
	stur	x28, [x29, #-120]
	adrp	x8, #2473984
	ldr	x1, [x8, #3808]  // sel readIntoBuffer:error:
	sub	x3, x29, #120
	mov	x0, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x23, x0
	ldur	x0, [x29, #-120]
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x28
	bl	imp_objc_release
	tbz	w23, #0, L1ca130
	adrp	x0, #4710400
	add	x0, x0, #2656
	mov	x1, x25
	bl	imp_objc_storeStrong
	adrp	x0, #4710400
	add	x0, x0, #2664
	ldr	x1, [sp, #40]
	bl	imp_objc_storeStrong
	mov	x0, x25
	bl	imp_objc_retain
	mov	x23, x0
	ldr	x25, [sp, #24]
	b	L1ca18c
L1ca128:
	str	x28, [sp, #40]
	b	L1ca138
L1ca130:
	str	x24, [sp, #40]
	mov	x28, x24
L1ca138:
	ldr	x25, [sp, #24]
	adrp	x8, #2482176
	ldr	x23, [x8, #2560]
	adrp	x8, #2461696
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2457600
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2326528  // str "konata: sound not decoded (%@)"
	add	x2, x2, #3968
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x23, #0
	ldr	x24, [sp, #40]
L1ca18c:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	mov	x28, x24
L1ca198:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L1ca1a8:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L1ca1b8:
	mov	x0, x22
	bl	imp_objc_release
	cbz	x23, L1ca4ec
	adrp	x22, #4710400
	ldr	x0, [x22, #2648]
	cbz	x0, L1ca1dc
	adrp	x8, #2457600
	ldr	x25, [x8, #3184]  // sel new
	b	L1ca208
L1ca1dc:
	adrp	x8, #2486272
	ldr	x0, [x8, #688]
	adrp	x8, #2457600
	ldr	x25, [x8, #3184]  // sel new
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	x8, [x22, #2648]
	str	x0, [x22, #2648]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x22, #2648]
L1ca208:
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2486272
	ldr	x0, [x8, #696]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #2486272
	ldr	x0, [x8, #704]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #3848]  // sel setRate:
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #2478080
	ldr	x26, [x8, #3856]  // sel attachNode:
	mov	x0, x22
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #2473984
	ldr	x26, [x8, #3832]  // sel format
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2478080
	ldr	x27, [x8, #3864]  // sel connect:to:format:
	mov	x0, x22
	mov	x1, x27
	mov	x2, x24
	mov	x3, x25
	mov	x4, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2478080
	ldr	x1, [x8, #3872]  // sel mainMixerNode
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	mov	x1, x27
	mov	x2, x25
	mov	x3, x28
	mov	x4, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2478080
	ldr	x1, [x8, #3880]  // sel isRunning
	mov	x0, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1ca36c
	adrp	x8, #2473984
	ldr	x1, [x8, #3704]  // sel prepare
	mov	x0, x22
	bl	imp_objc_msgSend
	stur	xzr, [x29, #-128]
	adrp	x8, #2478080
	ldr	x1, [x8, #3888]  // sel startAndReturnError:
	sub	x2, x29, #128
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x27, x0
	ldur	x0, [x29, #-128]
	bl	imp_objc_retain
	mov	x26, x0
	tbz	w27, #0, L1ca45c
	mov	x0, x26
	bl	imp_objc_release
L1ca36c:
	adrp	x8, #2465792
	ldr	x1, [x8, #3392]  // sel setVolume:
	mov	x0, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #4710400
	ldr	x9, [x8, #2672]
	add	x9, x9, #1
	str	x9, [x8, #2672]
	adrp	x8, #2105344
	ldr	x8, [x8, #768]
	str	x8, [sp, #88]
	nop
	ldr	d0, #615072
	str	d0, [sp, #96]
	adr	x8, #67944
	nop
	adrp	x9, #2179072
	add	x9, x9, #2808
	stp	x8, x9, [sp, #104]
	stp	x24, x22, [sp, #120]
	str	x25, [sp, #136]
	adrp	x8, #2478080
	ldr	x26, [x8, #3904]  // sel scheduleBuffer:atTime:options:completionCallbackType:completionHandler:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	add	x6, sp, #88
	mov	x0, x24
	mov	x1, x26
	mov	x2, x23
	mov	x3, #0
	mov	x4, #0
	mov	w5, #2
	bl	imp_objc_msgSend
	adrp	x8, #2465792
	ldr	x1, [x8, #3400]  // sel play
	mov	x0, x24
	bl	imp_objc_msgSend
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L1ca4f8
L1ca45c:
	adrp	x8, #2482176
	ldr	x27, [x8, #2560]
	adrp	x8, #2461696
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2457600
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2326528  // str "konata: audio engine did not start (%@)"
	add	x2, x2, #3872
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2478080
	ldr	x27, [x8, #3896]  // sel detachNode:
	mov	x0, x22
	mov	x1, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
L1ca4d4:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1ca4ec:
	mov	x0, x23
	bl	imp_objc_release
L1ca4f4:
	bl	sub_1c452c
L1ca4f8:
	adrp	x8, #2482176
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2461696
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2461696
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	w0, #100
	bl	imp_arc4random_uniform
	mov	x22, x0
	bl	sub_1ca804
	cmp	x0, w22, uxtw
	b.le	L1ca558
	adrp	x8, #2478080
	ldr	x1, [x8, #3280]  // sel bubbleOver:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
L1ca558:
	adrp	x8, #2478080
	ldr	x1, [x8, #3288]  // sel heartsOver:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2478080
	ldr	x1, [x8, #3296]  // sel blush:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #4710400
	ldrb	w9, [x8, #2592]
	cmp	w9, #1
	b.ne	L1ca5a8
	adrp	x8, #4710400
	ldr	x0, [x8, #2584]
	bl	imp_objc_retain
	mov	x22, x0
	cbnz	x22, L1ca64c
	b	L1ca70c
L1ca5a8:
	mov	w9, #1
	strb	w9, [x8, #2592]
	adrp	x0, #2326528  // str "konata.tapImage"
	add	x0, x0, #3744
	bl	sub_1c42fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x25, #4710400
	cbz	x0, L1ca624
	adrp	x8, #2482176
	ldr	x24, [x8, #2664]
	adrp	x8, #2461696
	ldr	x1, [x8, #2000]  // sel path
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2457600
	ldr	x1, [x8, #3840]  // sel imageWithContentsOfFile:
	mov	x0, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x25, #2584]
	str	x0, [x25, #2584]
	mov	x0, x8
	bl	imp_objc_release
	b	L1ca62c
L1ca624:
	ldr	x22, [x25, #2584]
	str	xzr, [x25, #2584]
L1ca62c:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x25, #2584]
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, L1ca70c
L1ca64c:
	adrp	x8, #2457600
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #2478080
	ldr	x1, [x8, #3216]  // sel wqv
	mov	x0, x21
	bl	imp_objc_msgSend
	fmov	d1, #-3.00000000
	fadd	d0, d0, d1
	adrp	x8, #2478080
	ldr	x1, [x8, #3224]  // sel setWqv:
	mov	x0, x21
	bl	imp_objc_msgSend
	add	x0, sp, #88
	mov	x1, x21
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #22272
	movk	w1, #5798, lsl #16
	bl	imp_dispatch_time
	mov	x23, x0
	adrp	x8, #2105344
	ldr	x8, [x8, #768]
	str	x8, [sp, #48]
	nop
	ldr	d0, #614280
	str	d0, [sp, #56]
	adr	x8, #500
	nop
	adrp	x9, #2105344
	add	x9, x9, #2176
	stp	x8, x9, [sp, #64]
	add	x8, sp, #48
	add	x24, x8, #32
	add	x1, sp, #88
	mov	x0, x24
	bl	imp_objc_copyWeak
	adrp	x1, #2105344
	ldr	x1, [x1, #808]
	add	x2, sp, #48
	mov	x0, x23
	bl	imp_dispatch_after
	mov	x0, x24
	bl	imp_objc_destroyWeak
	add	x0, sp, #88
	bl	imp_objc_destroyWeak
L1ca70c:
	adrp	x8, #2461696
	ldr	x1, [x8, #1400]  // sel state
	mov	x0, x21
	bl	imp_objc_msgSend
	cbnz	x0, L1ca73c
	adrp	x8, #2478080
	ldr	x1, [x8, #3120]  // sel hop:height:run:
	fmov	d0, #20.00000000
	fmov	d1, xzr
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
L1ca73c:
	mov	x0, x22
	bl	imp_objc_release
L1ca744:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	ldp	d9, d8, [sp, #176]
	add	sp, sp, #288
	ret
	b	L1ca77c
L1ca77c:
	mov	x26, x0
	cmp	w1, #1
	b.ne	L1ca7f8
	mov	x0, x26
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2482176
	ldr	x27, [x8, #2560]
	adrp	x8, #2461696
	ldr	x1, [x8, #576]  // sel reason
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2457600
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2326528  // str "konata: audio engine %@"
	add	x2, x2, #3904
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L1ca4d4
	mov	x26, x0
	bl	imp_objc_end_catch
L1ca7f8:
	mov	x0, x26
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1ca908 CLDKonataDirector -blush: v24@0:8@16
CLDKonataDirector_blush__1ca908:
	sub	sp, sp, #368
	stp	d13, d12, [sp, #224]
	stp	d11, d10, [sp, #240]
	stp	d9, d8, [sp, #256]
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	x0, x2
	adrp	x8, #2105344
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #3864]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2457600
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x28, #2482176
	str	x19, [sp, #88]
	str	x22, [sp, #32]
	str	q2, [sp, #16]
	cbnz	x19, L1cabd8
	str	x21, [sp, #8]
	adrp	x8, #2482176
	ldr	x0, [x8, #3496]
	adrp	x8, #2457600
	ldr	x1, [x8, #2984]  // sel layer
	mov	x20, x1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2457600
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #2326528  // str "cld.blush"
	add	x2, x2, #608
	str	x0, [sp, #88]
	bl	imp_objc_msgSend
	adrp	x8, #2105344
	ldr	x8, [x8, #920]
	ldr	x9, [x8]
	adrp	x8, #2473984
	ldr	x8, [x8, #1240]  // sel setType:
	stp	x8, x9, [sp, #64]
	adrp	x8, #2461696
	ldr	x26, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #2457600
	ldr	x27, [x8, #3136]  // sel CGColor
	nop
	ldr	x9, [x8, #2768]
	nop
	ldr	x8, [x8, #4064]
	stp	x8, x9, [sp, #48]
	adrp	x8, #2457600
	ldr	x8, [x8, #4072]  // sel setStartPoint:
	str	x8, [sp, #40]
	adrp	x8, #2457600
	ldr	x22, [x8, #4080]  // sel setEndPoint:
	adrp	x8, #2461696
	ldr	x8, [x8]  // sel addSublayer:
	str	x8, [sp, #80]
	mov	w8, #1
	adrp	x19, #2482176
	nop
	ldr	d8, #615236
	nop
	ldr	d9, #613396
	fmov	d10, #1.00000000
	fmov	d11, #0.75000000
	fmov	d12, #0.50000000
L1caa4c:
	mov	x21, x8
	adrp	x8, #2482176
	ldr	x0, [x8, #2832]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldp	x1, x2, [sp, #64]
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2696]
	mov	x1, x26
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	stur	x0, [x29, #-160]
	ldr	x0, [x19, #2696]
	fmov	d3, xzr
	mov	x1, x26
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	stur	x0, [x29, #-152]
	ldr	x0, [x28, #2592]
	sub	x2, x29, #160
	ldr	x1, [sp, #56]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x24
	ldr	x1, [sp, #48]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	adrp	x28, #2482176
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #40]
	mov	v0.16b, v12.16b
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x22
	mov	v0.16b, v10.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	ldp	x1, x0, [sp, #80]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	w8, #0
	tbnz	w21, #0, L1caa4c
	adrp	x8, #2469888
	ldr	x1, [x8, #3552]  // sel setOpacity:
	fmov	s0, wzr
	ldr	x21, [sp, #88]
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x22, [sp, #32]
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #80]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2502656
	ldr	x1, [x8, #3864]
	mov	x0, x22
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	ldr	x21, [sp, #8]
L1cabd8:
	adrp	x19, #2482176
	ldr	x0, [x19, #2856]
	adrp	x8, #2461696
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2856]
	adrp	x8, #2461696
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w26, #1
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2457600
	ldr	x1, [x8, #3120]  // sel setFrame:
	ldr	x0, [sp, #88]
	bl	imp_objc_msgSend
	mov	x19, #0
	nop
	ldr	d0, #614328
	ldr	q1, [sp, #16]
	fmul	d8, d1, d0
	nop
	ldr	d0, #614432
	fmul	d9, d1, d0
	nop
	ldr	d0, #615940
	fmul	d0, d1, d0
	str	d0, [sp, #160]
	adrp	x8, #1290240
	ldr	q0, [x8, #3616]
	fmul	v0.2d, v0.2d, v1.d[0]
	stur	q0, [sp, #168]
	str	d0, [sp, #184]
	adrp	x8, #2461696
	ldr	x21, [x8, #184]  // sel sublayers
	adrp	x8, #2457600
	ldr	x22, [x8, #3520]  // sel count
	nop
	ldr	x23, [x8, #3632]
	adrp	x8, #2465792
	ldr	x24, [x8, #1168]  // sel setBounds:
	adrp	x8, #2469888
	ldr	x25, [x8, #3648]  // sel setPosition:
	add	x28, sp, #160
L1cac90:
	mov	x20, x26
	ldr	x0, [sp, #88]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	cmp	x19, w27, sxtw
	b.ge	L1cad44
	ldr	x0, [sp, #88]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x27
	mov	x1, x24
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	add	x8, x28, x19, lsl #4
	ldp	d0, d1, [x8]
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	w26, #0
	mov	w19, #1
	tbnz	w20, #0, L1cac90
L1cad44:
	adrp	x8, #2482176
	ldr	x0, [x8, #2856]
	adrp	x8, #2461696
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x8, #2482176
	ldr	x0, [x8, #3384]
	adrp	x8, #2461696
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #2260992  // str "opacity"
	add	x2, x2, #2784
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x28, #2482176
	ldr	x0, [x28, #2576]
	adrp	x8, #2457600
	ldr	x19, [x8, #2736]  // sel numberWithInt:
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #128]
	ldr	x0, [x28, #2576]
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #136]
	ldr	x0, [x28, #2576]
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #144]
	ldr	x0, [x28, #2576]
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #152]
	adrp	x20, #2482176
	ldr	x0, [x20, #2592]
	adrp	x8, #2457600
	ldr	x22, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #128
	mov	x1, x22
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2465792
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x21
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #2576]
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #96]
	ldr	x0, [x28, #2576]
	adrp	x8, #2457600
	ldr	x25, [x8, #2744]  // sel numberWithDouble:
	nop
	ldr	d0, #613628
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #104]
	ldr	x0, [x28, #2576]
	nop
	ldr	d0, #612624
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #112]
	ldr	x0, [x28, #2576]
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #120]
	ldr	x0, [x20, #2592]
	add	x2, sp, #96
	mov	x1, x22
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2469888
	ldr	x1, [x8, #3312]  // sel setKeyTimes:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2465792
	ldr	x1, [x8, #8]  // sel setDuration:
	fmov	d0, #1.50000000
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2465792
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #2326528  // str "cld.blush"
	add	x3, x3, #608
	ldr	x19, [sp, #88]
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #2105344
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1caff0
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	ldp	d9, d8, [sp, #256]
	ldp	d11, d10, [sp, #240]
	ldp	d13, d12, [sp, #224]
	add	sp, sp, #368
	ret
L1caff0:
	bl	imp___stack_chk_fail

// @function 1caff4 CLDKonataDirector -pan: v24@0:8@16
CLDKonataDirector_pan__1caff4:
	stp	d11, d10, [sp, #-112]!
	stp	d9, d8, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2473984
	ldr	x1, [x8, #2840]  // sel stage
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2482176
	ldr	x0, [x8, #592]
	adrp	x8, #2453504
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x21, #0
	ccmp	w0, #0, #4, ne
	b.eq	L1cb3ac
	adrp	x8, #2457600
	ldr	x1, [x8, #1368]  // sel locationInView:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	adrp	x8, #2457600
	ldr	x1, [x8, #1400]  // sel state
	mov	x0, x19
	bl	imp_objc_msgSend
	sub	x8, x0, #3
	cmp	x8, #3
	b.hs	L1cb16c
	adrp	x8, #2461696
	ldr	x1, [x8, #2080]  // sel velocityInView:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	adrp	x8, #1286144
	ldr	d1, [x8, #3240]
	fmaxnm	d0, d0, d1
	nop
	ldr	d1, #611836
	fmin	d0, d0, d1
	nop
	ldr	d9, #611680
	fmul	d0, d0, d9
	adrp	x8, #2473984
	ldr	x1, [x8, #3072]  // sel setVx:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x8, #-4568620346990657536
	fmov	d0, x8
	fmaxnm	d0, d8, d0
	mov	x8, #4654751689864118272
	fmov	d1, x8
	fmin	d0, d0, d1
	fmul	d0, d0, d9
	adrp	x8, #2473984
	ldr	x1, [x8, #3064]  // sel setVy:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2465792
	ldr	x1, [x8, #3416]  // sel floating
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	w0, #0
	mov	w8, #3
	cinc	x2, x8, ne
	adrp	x8, #2457600
	ldr	x1, [x8, #3176]  // sel setState:
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L1cb3ac
L1cb16c:
	cmp	x0, #2
	b.eq	L1cb240
	cmp	x0, #1
	b.ne	L1cb3ac
	adrp	x8, #2457600
	ldr	x1, [x8, #3176]  // sel setState:
	mov	x0, x20
	mov	w2, #2
	bl	imp_objc_msgSend
	bl	imp_CACurrentMediaTime
	adrp	x8, #2473984
	ldr	x1, [x8, #3304]  // sel setGrabAt:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2473984
	ldr	x1, [x8, #3240]  // sel setLean:
	fmov	d0, xzr
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2473984
	ldr	x1, [x8, #3056]  // sel x
	mov	x0, x20
	bl	imp_objc_msgSend
	fsub	d9, d0, d9
	adrp	x8, #2465792
	ldr	x1, [x8, #3640]  // sel y
	mov	x0, x20
	bl	imp_objc_msgSend
	fsub	d1, d0, d8
	adrp	x8, #2473984
	ldr	x1, [x8, #3312]  // sel setGrab:
	mov	x0, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #2457600
	ldr	x1, [x8, #1848]  // sel bringSubviewToFront:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2478080
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2457600
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2457600
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	L1cb3ac
L1cb240:
	adrp	x8, #2473984
	ldr	x23, [x8, #2928]  // sel side
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	fmov	d1, #0.50000000
	fmul	d10, d0, d1
	adrp	x8, #2453504
	ldr	x25, [x8, #3008]  // sel bounds
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	fsub	d11, d2, d10
	adrp	x8, #2473984
	ldr	x24, [x8, #3320]  // sel grab
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	fadd	d0, d9, d0
	fcmp	d10, d0
	fcsel	d0, d0, d10, mi
	fcmp	d11, d0
	fcsel	d0, d11, d0, mi
	adrp	x8, #2473984
	ldr	x1, [x8, #3008]  // sel setX:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2465792
	ldr	x1, [x8, #3416]  // sel floating
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L1cb2d4
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	b	L1cb2e8
L1cb2d4:
	adrp	x8, #2473984
	ldr	x1, [x8, #2968]  // sel ground
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
L1cb2e8:
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	fmov	d1, #8.00000000
	fadd	d10, d0, d1
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	fadd	d0, d8, d1
	fcmp	d10, d0
	fcsel	d0, d0, d10, mi
	fcmp	d9, d0
	fcsel	d0, d9, d0, mi
	adrp	x8, #2465792
	ldr	x1, [x8, #3528]  // sel setY:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2461696
	ldr	x1, [x8, #2080]  // sel velocityInView:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #1286144
	ldr	d0, [x8, #3456]
	fdiv	d0, d8, d0
	nop
	ldr	d1, #614204
	fmaxnm	d0, d0, d1
	nop
	ldr	d1, #611072
	fmin	d0, d0, d1
	adrp	x8, #2473984
	ldr	x1, [x8, #3240]  // sel setLean:
	mov	x0, x20
	bl	imp_objc_msgSend
	fabs	d0, d8
	mov	x8, #4633641066610819072
	fmov	d1, x8
	fcmp	d0, d1
	b.le	L1cb3ac
	fcmp	d8, #0.0
	fmov	d0, #1.00000000
	fmov	d1, #-1.00000000
	fcsel	d0, d1, d0, mi
	adrp	x8, #2473984
	ldr	x1, [x8, #2888]  // sel setFace:
	mov	x0, x20
	bl	imp_objc_msgSend
L1cb3ac:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #112
	b	imp_objc_release

// @function 1cb3e0 CLDKonataDirector -bubbleOver: v24@0:8@16
CLDKonataDirector_bubbleOver__1cb3e0:
	sub	sp, sp, #352
	stp	d11, d10, [sp, #224]
	stp	d9, d8, [sp, #240]
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x22, x2
	mov	x21, x0
	add	x26, sp, #128
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	bl	sub_1cb890
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2478080
	ldr	x0, [x8, #2656]
	adrp	x8, #2453504
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	bl	imp_arc4random_uniform
	mov	w2, w0
	adrp	x8, #2453504
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2478080
	ldr	x0, [x8, #2640]
	adrp	x8, #2453504
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2101248
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #2453504
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d0, #13.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x20
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x25, #2478080
	ldr	x0, [x25, #2696]
	adrp	x8, #2457600
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d0, #611976
	fmov	d1, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x25, #2696]
	adrp	x8, #2457600
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2453504
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2453504
	ldr	x24, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #11.00000000
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2101248
	ldr	x8, [x8, #840]
	ldr	x25, [x8]
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2453504
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2457600
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #4641240890982006784
	fmov	d0, x8
	mov	x8, #4630826316843712512
	fmov	d1, x8
	mov	x0, x20
	bl	imp_objc_msgSend
	fmov	d1, #18.00000000
	fadd	d2, d0, d1
	adrp	x8, #2461696
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d3, #22.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2473984
	ldr	x1, [x8, #3056]  // sel x
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #2465792
	ldr	x1, [x8, #3640]  // sel y
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	adrp	x8, #2473984
	ldr	x1, [x8, #2928]  // sel side
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x23
	bl	imp_objc_release
	fsub	d0, d9, d10
	fmov	d1, #-16.00000000
	fadd	d1, d0, d1
	adrp	x8, #2457600
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	x0, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	nop
	ldr	d0, #610444
	sub	x8, x29, #160
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldp	q0, q1, [x26, #48]
	str	q0, [sp, #128]
	ldr	q0, [x26, #80]
	stp	q1, q0, [x26, #16]
	adrp	x8, #2453504
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #128
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2457600
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2473984
	ldr	x1, [x8, #2840]  // sel stage
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x22, #2478080
	ldr	x21, [x22, #2744]
	adrp	x23, #2101248
	ldr	x23, [x23, #768]
	str	x23, [sp, #88]
	nop
	ldr	d8, #610016
	str	d8, [sp, #96]
	adr	x8, #1056
	nop
	adrp	x24, #2101248
	add	x24, x24, #2368
	stp	x8, x24, [sp, #104]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #120]
	adrp	x8, #2453504
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	nop
	ldr	d0, #609936
	nop
	ldr	d2, #609968
	nop
	ldr	d3, #609912
	fmov	d1, xzr
	add	x3, sp, #88
	mov	x0, x21
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x21, [x22, #2744]
	str	x23, [sp, #48]
	str	d8, [sp, #56]
	adr	x8, #1052
	nop
	stp	x8, x24, [sp, #64]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #80]
	str	x23, [sp, #8]
	adr	x8, #1132
	nop
	adrp	x9, #2101248
	add	x9, x9, #3584
	str	d8, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	adrp	x8, #2457600
	ldr	x20, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	bl	imp_objc_retain
	mov	x22, x0
	nop
	ldr	d0, #609860
	nop
	ldr	d1, #610236
	add	x3, sp, #48
	add	x4, sp, #8
	mov	x0, x21
	mov	x1, x20
	mov	w2, #65536
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	ldp	d9, d8, [sp, #240]
	ldp	d11, d10, [sp, #224]
	add	sp, sp, #352
	ret

// @function 1cbc68 CLDKonataDirector -heartsOver: v24@0:8@16
CLDKonataDirector_heartsOver__1cbc68:
	stp	d15, d14, [sp, #-160]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	sub	sp, sp, #400
	str	x0, [sp, #208]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4706304
	ldrb	w9, [x8, #2576]
	cmp	w9, #1
	b.ne	L1cbccc
	adrp	x8, #4706304
	ldr	x0, [x8, #2568]
	bl	imp_objc_retain
	mov	x21, x0
	b	L1cbd6c
L1cbccc:
	mov	w9, #1
	strb	w9, [x8, #2576]
	adrp	x0, #2322432  // str "konata.effect"
	add	x0, x0, #1408
	bl	sub_1c42fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x23, #4706304
	cbz	x0, L1cbd48
	adrp	x8, #2478080
	ldr	x22, [x8, #2664]
	adrp	x8, #2457600
	ldr	x1, [x8, #2000]  // sel path
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #3840]  // sel imageWithContentsOfFile:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, #2568]
	str	x0, [x23, #2568]
	mov	x0, x8
	bl	imp_objc_release
	b	L1cbd50
L1cbd48:
	ldr	x21, [x23, #2568]
	str	xzr, [x23, #2568]
L1cbd50:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2568]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
L1cbd6c:
	adrp	x8, #2453504
	ldr	x9, [x8, #3088]  // sel initWithImage:
	nop
	ldr	x8, [x8, #3016]
	stp	x8, x9, [sp, #88]
	adrp	x8, #2461696
	ldr	x9, [x8, #1168]  // sel setBounds:
	adrp	x8, #2453504
	ldr	x8, [x8, #3184]  // sel new
	stp	x8, x9, [sp, #72]
	adrp	x8, #2453504
	ldr	x8, [x8, #3192]  // sel setText:
	str	x8, [sp, #64]
	adrp	x8, #2101248
	ldr	x8, [x8, #496]
	ldr	d0, [x8]
	str	d0, [sp, #56]
	adrp	x8, #2457600
	ldr	x9, [x8, #1632]  // sel systemFontOfSize:weight:
	adrp	x8, #2453504
	ldr	x8, [x8, #3056]  // sel setFont:
	stp	x8, x9, [sp, #40]
	adrp	x8, #2457600
	ldr	x9, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #2453504
	ldr	x8, [x8, #3072]  // sel setTextColor:
	stp	x8, x9, [sp, #24]
	adrp	x8, #2457600
	ldr	x8, [x8, #3336]  // sel sizeToFit
	str	x8, [sp, #16]
	adrp	x13, #2473984
	adrp	x14, #2473984
	adrp	x15, #2465792
	adrp	x8, #2457600
	adrp	x9, #2457600
	adrp	x10, #2473984
	adrp	x11, #2453504
	adrp	x12, #2457600
	fmov	d9, xzr
	mov	w27, #3
	ldr	x13, [x13, #3056]
	str	x13, [sp, #200]
	ldr	x25, [x14, #2928]
	ldr	x13, [x15, #3640]
	str	x13, [sp, #192]
	nop
	ldr	d10, #903444
	nop
	ldr	d0, #610124
	str	d0, [sp, #8]
	nop
	ldr	d0, #608568
	str	d0, [sp]
	fmov	d12, #1.00000000
	adrp	x13, #1286144
	ldr	d0, [x13, #3464]
	str	d0, [sp, #184]
	nop
	ldr	d0, #608516
	str	d0, [sp, #176]
	nop
	ldr	d0, #611328
	str	d0, [sp, #168]
	nop
	ldr	d0, #608324
	str	d0, [sp, #160]
	nop
	ldr	d11, #608200
	nop
	ldr	d0, #608384
	str	d0, [sp, #152]
	nop
	ldr	d0, #608564
	str	d0, [sp, #144]
	nop
	ldr	d0, #608176
	str	d0, [sp, #136]
	nop
	ldr	d14, #608212
	ldr	x13, [x8, #200]
	ldr	x8, [x9, #32]
	stp	x8, x13, [sp, #120]
	ldr	x9, [x10, #2840]
	ldr	x8, [x11, #3032]
	stp	x8, x9, [sp, #104]
	ldr	x19, [x12, #1240]
	adrp	x22, #2478080
	adrp	x23, #2101248
	ldr	x23, [x23, #768]
	adrp	x24, #2101248
	add	x24, x24, #2368
L1cbed8:
	cbz	x21, L1cbf40
	adrp	x8, #2478080
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	ldr	x1, [sp, #96]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x28, x0
	ldr	x1, [sp, #88]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d10
	fmov	d1, #10.00000000
	fmul	d0, d0, d1
	fmov	d1, #16.00000000
	fadd	d2, d0, d1
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x28
	ldr	x1, [sp, #80]
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	b	L1cc00c
L1cbf40:
	adrp	x8, #2478080
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x28, x0
	ldr	x1, [sp, #64]
	adrp	x2, #2322432  // str "\u2665"
	add	x2, x2, #640
	bl	imp_objc_msgSend
	adrp	x8, #2478080
	ldr	x26, [x8, #3112]
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d10
	fmov	d1, #7.00000000
	fmul	d0, d0, d1
	fmov	d1, #12.00000000
	fadd	d0, d0, d1
	mov	x0, x26
	ldr	x1, [sp, #48]
	ldr	d1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x28
	ldr	x1, [sp, #40]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2478080
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #32]
	mov	v0.16b, v12.16b
	ldp	d2, d1, [sp]
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x28
	ldr	x1, [sp, #24]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
L1cc00c:
	mov	x0, x20
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	v15.16b, v0.16b
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	d1, [sp, #184]
	fmul	d8, d0, d1
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	d1, [sp, #176]
	fmul	d0, d0, d1
	fsub	d13, d0, d8
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d10
	fmul	d0, d13, d0
	fadd	d0, d8, d0
	fadd	d15, d15, d0
	mov	x0, x20
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	d1, [sp, #168]
	fmul	d0, d0, d1
	fadd	d1, d8, d0
	mov	x0, x28
	ldr	x1, [sp, #128]
	mov	v0.16b, v15.16b
	bl	imp_objc_msgSend
	fmov	d0, xzr
	mov	x0, x28
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #208]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #104]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d10
	mov	x8, #4631389266797133824
	fmov	d1, x8
	fmul	d0, d0, d1
	fmov	d1, #-22.00000000
	fadd	d13, d0, d1
	mov	w0, #10001
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d10
	mov	x8, #4629700416936869888
	fmov	d1, x8
	fmul	d0, d0, d1
	mov	x8, #4630826316843712512
	fmov	d1, x8
	fadd	d15, d0, d1
	ldr	x26, [x22, #2744]
	stur	x23, [x29, #-192]
	stur	d11, [x29, #-184]
	ldr	d0, [sp, #160]
	fmul	d8, d9, d0
	adr	x8, #376
	nop
	stp	x8, x24, [x29, #-176]
	mov	x0, x28
	bl	imp_objc_retain
	mov	x28, x0
	stur	x0, [x29, #-160]
	sub	x3, x29, #192
	mov	x0, x26
	mov	x1, x19
	ldr	d0, [sp, #152]
	mov	v1.16b, v8.16b
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x26, [x22, #2744]
	stur	x23, [x29, #-248]
	stur	d11, [x29, #-240]
	adr	x9, #324
	nop
	adrp	x8, #2179072
	add	x8, x8, #816
	stp	x9, x8, [x29, #-232]
	mov	x0, x28
	bl	imp_objc_retain
	mov	x28, x0
	stur	x0, [x29, #-216]
	stp	d13, d15, [x29, #-208]
	sub	x3, x29, #248
	mov	x0, x26
	mov	x1, x19
	ldr	d0, [sp, #144]
	mov	v1.16b, v8.16b
	mov	w2, #131072
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x26, [x22, #2744]
	ldr	d0, [sp, #136]
	fadd	d8, d8, d0
	str	x23, [sp, #256]
	str	d11, [sp, #264]
	adr	x8, #400
	nop
	stp	x8, x24, [sp, #272]
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #288]
	str	x23, [sp, #216]
	str	d11, [sp, #224]
	adr	x9, #388
	nop
	adrp	x8, #2097152
	add	x8, x8, #3584
	stp	x9, x8, [sp, #232]
	str	x0, [sp, #248]
	bl	imp_objc_retain
	mov	x28, x0
	add	x3, sp, #256
	add	x4, sp, #216
	mov	x0, x26
	mov	x1, x19
	mov	v0.16b, v14.16b
	mov	v1.16b, v8.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldur	x0, [x29, #-216]
	bl	imp_objc_release
	ldur	x0, [x29, #-160]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	fadd	d9, d9, d12
	subs	w27, w27, #1
	b.ne	L1cbed8
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	sp, sp, #400
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #160
	ret

// @function 1cc390 CLDKonataDirector -reloadImages v16@0:8
CLDKonataDirector_reloadImages_1cc390:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x19, x0
	adrp	x8, #2097152
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x8, #4702208
	ldr	x0, [x8, #2552]
	str	xzr, [x8, #2552]
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2469888
	ldr	x1, [x8, #2840]  // sel stage
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2469888
	ldr	x1, [x8, #2800]  // sel konatas
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2449408
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1cc4cc
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, #2449408
L1cc450:
	mov	x27, #0
	ldr	x22, [x26, #3536]
L1cc458:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1cc470
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1cc470:
	ldr	x8, [sp, #8]
	ldr	x23, [x8, x27, lsl #3]
	bl	sub_1c5ae4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	add	x27, x27, #1
	cmp	x27, x21
	b.lo	L1cc458
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1cc450
L1cc4cc:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2097152
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1cc50c
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
L1cc50c:
	bl	imp___stack_chk_fail

// @function 1cc554 CLDKonataDirector -setLast: v24@0:8d16
CLDKonataDirector_setLast__1cc554:
	str	d0, [x0, #40]
	ret

// @function 1cc594 CLDKonataDirector -setWaveWidth: v24@0:8d16
CLDKonataDirector_setWaveWidth__1cc594:
	str	d0, [x0, #48]
	ret

// @function 1cc5a4 CLDKonataDirector -setLastVideo: v24@0:8d16
CLDKonataDirector_setLastVideo__1cc5a4:
	str	d0, [x0, #56]
	ret

// @function 1cc5ac CLDKonataDirector -.cxx_destruct v16@0:8
CLDKonataDirector__cxx_destruct_1cc5ac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #32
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
