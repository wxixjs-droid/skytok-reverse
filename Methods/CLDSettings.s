// @function 38f18 CLDSettings +shared @16@0:8
CLDSettings_class_shared_38f18:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4165632
	ldr	x8, [x8, #3608]
	cmn	x8, #1
	b.ne	L38f40
L38f30:
	adrp	x8, #4165632
	ldr	x0, [x8, #3600]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
L38f40:
	adrp	x0, #4165632
	add	x0, x0, #3608
	adrp	x1, #3817472
	add	x1, x1, #168
	bl	imp_dispatch_once
	b	L38f30

// @function 38f8c CLDSettings -init @16@0:8
CLDSettings_init_38f8c:
	sub	sp, sp, #432
	stp	d9, d8, [sp, #320]
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	adrp	x8, #3751936
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #4132864
	ldr	x8, [x8, #1240]
	stp	x0, x8, [sp, #136]
	adrp	x8, #4112384
	ldr	x1, [x8, #264]  // sel init
	add	x0, sp, #136
	bl	imp_objc_msgSendSuper2
	mov	x22, x0
	cbz	x0, L39260
	adrp	x19, #4128768
	ldr	x0, [x19, #2904]
	bl	imp_objc_alloc
	adrp	x8, #4112384
	ldr	x1, [x8, #272]  // sel initWithSuiteName:
	adrp	x2, #3862528  // str "com.claudetok.ios.settings"
	add	x2, x2, #3712
	bl	imp_objc_msgSend
	mov	x20, x0
	cbz	x0, L39018
	mov	w19, #0
	mov	x21, x20
	b	L39038
L39018:
	ldr	x0, [x19, #2904]
	adrp	x8, #4104192
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w19, #1
L39038:
	str	x22, [sp]
	add	x22, x22, #8
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_storeStrong
	cbz	w19, L39058
	mov	x0, x21
	bl	imp_objc_release
L39058:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4124672
	ldr	x0, [x8, #2912]
	adrp	x8, #4104192
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4161536
	ldr	x8, [x9, #3616]
	str	x0, [x9, #3616]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4124672
	ldr	x0, [x8, #2616]
	adrp	x8, #4100096
	ldr	x20, [x8, #2888]  // sel defaultCenter
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3747840
	ldr	x8, [x8, #296]
	ldr	x2, [x8]
	adrp	x8, #4100096
	ldr	x21, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #3813376
	add	x5, x5, #200
	mov	x1, x21
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x22]
	bl	imp_objc_retain
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	adrp	x8, #3858432  // str "UIApplicationDidEnterBackgroundNotification"
	add	x8, x8, #3808
	stp	q0, q0, [sp, #96]
	adrp	x9, #3858432  // str "UIApplicationWillTerminateNotification"
	add	x9, x9, #3840
	adrp	x10, #3858432  // str "UIApplicationWillResignActiveNotification"
	add	x10, x10, #3872
	stp	x8, x9, [sp, #152]
	str	x10, [sp, #168]
	adrp	x8, #4124672
	ldr	x0, [x8, #2592]
	adrp	x8, #4100096
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #152
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4100096
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #176
	stp	x1, x0, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L3924c
	mov	x25, x0
	ldr	x8, [sp, #80]
	ldr	x19, [x8]
	adrp	x8, #2256896
	ldr	d8, [x8, #1600]
	adr	x28, #356
	nop
	adrp	x23, #3813376
	add	x23, x23, #232
L39190:
	mov	x24, #0
L39194:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L391ac
	ldr	x0, [sp, #16]
	bl	imp_objc_enumerationMutation
L391ac:
	ldr	x8, [sp, #72]
	ldr	x26, [x8, x24, lsl #3]
	adrp	x8, #4124672
	ldr	x0, [x8, #2616]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3747840
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	str	d8, [sp, #32]
	stp	x28, x23, [sp, #40]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #56]
	add	x5, sp, #24
	mov	x0, x27
	mov	x1, x21
	mov	x2, x26
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x24, x25
	b.lo	L39194
	add	x2, sp, #64
	add	x3, sp, #176
	ldp	x1, x0, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L39190
L3924c:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x22, [sp]
L39260:
	ldur	x8, [x29, #-112]
	adrp	x9, #3747840
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L392a0
	mov	x0, x22
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	ldp	d9, d8, [sp, #320]
	add	sp, sp, #432
	ret
L392a0:
	bl	imp___stack_chk_fail

// @function 392f4 CLDSettings -notifyChanged v16@0:8
CLDSettings_notifyChanged_392f4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4145152
	mov	w9, #-1
	str	w9, [x8, #1208]
	adrp	x20, #4161536
	add	x20, x20, #3624
	mov	x0, x20
	bl	imp_os_unfair_lock_lock
	adrp	x8, #4161536
	ldr	x0, [x8, #3616]
	adrp	x8, #4104192
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_os_unfair_lock_unlock
	adrp	x8, #4124672
	ldr	x0, [x8, #2616]
	adrp	x8, #4100096
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4108288
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #3858432  // str "CLDSettingsDidChangeNotification"
	add	x2, x2, #3680
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 39384 CLDSettings -mode q16@0:8
CLDSettings_mode_39384:
	ldr	x0, [x0, #8]
	adrp	x8, #4100096
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3858432  // str "cld.mode"
	add	x2, x2, #3744
	b	imp_objc_msgSend

// @function 3939c CLDSettings -accent q16@0:8
CLDSettings_accent_3939c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	ldr	x0, [x0, #8]
	adrp	x8, #4100096
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3858432  // str "cld.accent"
	add	x2, x2, #3776
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L393f4
	ldr	x0, [x20, #8]
	adrp	x8, #4100096
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3858432  // str "cld.accent"
	add	x2, x2, #3776
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L393f8
L393f4:
	mov	w20, #4
L393f8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 39410 CLDSettings -setMode: v24@0:8q16
CLDSettings_setMode__39410:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #8]
	adrp	x8, #4100096
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3858432  // str "cld.mode"
	add	x3, x3, #3744
	bl	imp_objc_msgSend
	adrp	x8, #4108288
	ldr	x1, [x8, #288]  // sel notifyChanged
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 39450 CLDSettings -setAccent: v24@0:8q16
CLDSettings_setAccent__39450:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #8]
	adrp	x8, #4100096
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3858432  // str "cld.accent"
	add	x3, x3, #3776
	bl	imp_objc_msgSend
	adrp	x8, #4108288
	ldr	x1, [x8, #288]  // sel notifyChanged
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 39490 CLDSettings -cachedObjectForKey: @24@0:8@16
CLDSettings_cachedObjectForKey__39490:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L394f4
	bl	sub_3bad8
	mov	x21, x0
	adrp	x8, #4108288
	ldr	x1, [x8, #296]  // sel cachedObjectForKeyRaw:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	w21, L39584
	cbz	x20, L394fc
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	b	L39578
L394f4:
	mov	x20, #0
	b	L39584
L394fc:
	adrp	x8, #4100096
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3858432  // str "default:"
	add	x0, x0, #3904
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_3bae4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4124672
	ldr	x0, [x8, #3320]
	adrp	x8, #4100096
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4100096
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, xzr, x22, ne
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
L39578:
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x21
L39584:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 395a0 CLDSettings -cachedObjectForKeyRaw: @24@0:8@16
CLDSettings_cachedObjectForKeyRaw__395a0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L39644
	adrp	x22, #4161536
	add	x22, x22, #3624
	mov	x0, x22
	bl	imp_os_unfair_lock_lock
	adrp	x23, #4161536
	ldr	x0, [x23, #3616]
	adrp	x8, #4104192
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_os_unfair_lock_unlock
	cbz	x20, L3964c
	adrp	x8, #4124672
	ldr	x0, [x8, #3320]
	adrp	x8, #4104192
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x20, x0
	csel	x0, xzr, x20, eq
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	b	L3971c
L39644:
	mov	x21, #0
	b	L39724
L3964c:
	ldr	x0, [x21, #8]
	adrp	x8, #4100096
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #4161536
	add	x0, x0, #3624
	bl	imp_os_unfair_lock_lock
	ldr	x0, [x23, #3616]
	adrp	x8, #4100096
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #601
	b.lo	L396a0
	ldr	x0, [x23, #3616]
	adrp	x8, #4104192
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
L396a0:
	cbz	x20, L396c0
	ldr	x0, [x23, #3616]
	adrp	x8, #4104192
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
	b	L39700
L396c0:
	adrp	x8, #4124672
	ldr	x0, [x8, #3320]
	adrp	x8, #4104192
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x23, #3616]
	adrp	x8, #4104192
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x21
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L39700:
	adrp	x0, #4161536
	add	x0, x0, #3624
	bl	imp_os_unfair_lock_unlock
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	mov	x20, x0
L3971c:
	mov	x0, x20
	bl	imp_objc_release
L39724:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 39744 CLDSettings -perfMode B16@0:8
CLDSettings_perfMode_39744:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x21, #4145152
	ldr	w20, [x21, #1208]
	tbz	w20, #31, L397c0
	adrp	x8, #4108288
	ldr	x1, [x8, #304]  // sel cachedObjectForKey:
	adrp	x2, #3858432  // str "perf.mode"
	add	x2, x2, #3936
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4104192
	ldr	x20, [x8, #856]  // sel boolValue
	adrp	x8, #4100096
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L397b0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L397b4
L397b0:
	mov	w20, #0
L397b4:
	str	w20, [x21, #1208]
	mov	x0, x19
	bl	imp_objc_release
L397c0:
	cmp	w20, #1
	cset	w0, eq
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 397d8 CLDSettings -storedBoolForKey: B24@0:8@16
CLDSettings_storedBoolForKey__397d8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4104192
	ldr	x21, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3858432  // str "feature."
	add	x2, x2, #3968
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L3982c
	adrp	x2, #3858432  // str "fun."
	add	x2, x2, #4000
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L39844
L3982c:
	bl	sub_3ca7c
	cbz	w0, L39850
	bl	sub_3dedc
	cbz	w0, L39850
	bl	sub_3df60
	tbnz	w0, #0, L39850
L39844:
	mov	x0, x19
	bl	sub_39940
	tbz	w0, #0, L39870
L39850:
	mov	w21, #0
L39854:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L39870:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #4161536
	ldr	x8, [x8, #3640]
	cmn	x8, #1
	b.ne	L398c0
	cbz	x21, L398d8
L39890:
	adrp	x8, #4161536
	ldr	x0, [x8, #3632]
	adrp	x8, #4100096
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L398e0
	mov	w21, #1
	b	L39854
L398c0:
	adrp	x0, #4161536
	add	x0, x0, #3640
	adrp	x1, #3813376
	add	x1, x1, #280
	bl	imp_dispatch_once
	cbnz	x21, L39890
L398d8:
	mov	x0, x21
	bl	imp_objc_release
L398e0:
	adrp	x8, #4108288
	ldr	x1, [x8, #304]  // sel cachedObjectForKey:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4104192
	ldr	x21, [x8, #856]  // sel boolValue
	adrp	x8, #4100096
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L39930
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	b	L39934
L39930:
	mov	w21, #0
L39934:
	mov	x0, x20
	bl	imp_objc_release
	b	L39854

// @function 39a00 CLDSettings -boolForKey: B24@0:8@16
CLDSettings_boolForKey__39a00:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4145152
	ldr	w8, [x8, #1208]
	cbz	w8, L39a38
	adrp	x8, #4104192
	ldr	x1, [x8, #2064]  // sel perfMode
	mov	x0, x20
	bl	imp_objc_msgSend
L39a38:
	adrp	x8, #4108288
	ldr	x1, [x8, #312]  // sel storedBoolForKey:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 39a68 CLDSettings -integerForKey: q24@0:8@16
CLDSettings_integerForKey__39a68:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_39940
	tbz	w0, #0, L39a98
	mov	x21, #0
	b	L39b10
L39a98:
	adrp	x8, #4145152
	ldr	w8, [x8, #1208]
	cbz	w8, L39ab4
	adrp	x8, #4104192
	ldr	x1, [x8, #2064]  // sel perfMode
	mov	x0, x20
	bl	imp_objc_msgSend
L39ab4:
	adrp	x8, #4108288
	ldr	x1, [x8, #304]  // sel cachedObjectForKey:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4100096
	ldr	x21, [x8, #2824]  // sel integerValue
	nop
	ldr	x1, [x8, #2832]
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L39b04
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	b	L39b08
L39b04:
	mov	x21, #0
L39b08:
	mov	x0, x20
	bl	imp_objc_release
L39b10:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 39b2c CLDSettings -setBool:forKey: v28@0:8B16@20
CLDSettings_setBool_forKey__39b2c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x2
	mov	x20, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [x20, #8]
	adrp	x8, #4100096
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4124672
	ldr	x0, [x8, #2576]
	adrp	x8, #4100096
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4100096
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L39bcc
	adrp	x8, #4104192
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	w0, w21
	b.ne	L39bcc
	adrp	x8, #4100096
	ldr	x1, [x8, #2824]  // sel integerValue
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	x0, x21
	b.eq	L39bf4
L39bcc:
	ldr	x0, [x20, #8]
	adrp	x8, #4100096
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	mov	x2, x21
	mov	x3, x19
	bl	imp_objc_msgSend
	adrp	x8, #4108288
	ldr	x1, [x8, #288]  // sel notifyChanged
	mov	x0, x20
	bl	imp_objc_msgSend
L39bf4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 39c10 CLDSettings -setInteger:forKey: v32@0:8q16@24
CLDSettings_setInteger_forKey__39c10:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x2
	mov	x20, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [x20, #8]
	adrp	x8, #4100096
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4124672
	ldr	x0, [x8, #2576]
	adrp	x8, #4100096
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4100096
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L39c98
	adrp	x8, #4100096
	ldr	x1, [x8, #2824]  // sel integerValue
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	x0, x21
	b.eq	L39cc0
L39c98:
	ldr	x0, [x20, #8]
	adrp	x8, #4100096
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	mov	x2, x21
	mov	x3, x19
	bl	imp_objc_msgSend
	adrp	x8, #4108288
	ldr	x1, [x8, #288]  // sel notifyChanged
	mov	x0, x20
	bl	imp_objc_msgSend
L39cc0:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 39cdc CLDSettings -objectForKey: @24@0:8@16
CLDSettings_objectForKey__39cdc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4104192
	ldr	x21, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3858432  // str "feature."
	add	x2, x2, #3968
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L39d30
	adrp	x2, #3858432  // str "fun."
	add	x2, x2, #4000
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L39d48
L39d30:
	bl	sub_3ca7c
	cbz	w0, L39d54
	bl	sub_3dedc
	cbz	w0, L39d54
	bl	sub_3df60
	cbnz	w0, L39d54
L39d48:
	mov	x0, x19
	bl	sub_39940
	cbz	w0, L39d94
L39d54:
	adrp	x8, #4124672
	ldr	x0, [x8, #2576]
	adrp	x8, #4100096
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #0
	bl	imp_objc_msgSend
L39d6c:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
L39d94:
	adrp	x8, #4145152
	ldr	w8, [x8, #1208]
	cbz	w8, L39db0
	adrp	x8, #4104192
	ldr	x1, [x8, #2064]  // sel perfMode
	mov	x0, x20
	bl	imp_objc_msgSend
L39db0:
	adrp	x8, #4108288
	ldr	x1, [x8, #304]  // sel cachedObjectForKey:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L39d6c

// @function 39dc8 CLDSettings -setObject:forKey: v32@0:8@16@24
CLDSettings_setObject_forKey__39dc8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #8]
	cbz	x2, L39df0
	adrp	x8, #4100096
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	bl	imp_objc_msgSend
	b	L39e00
L39df0:
	adrp	x8, #4104192
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	mov	x2, x3
	bl	imp_objc_msgSend
L39e00:
	adrp	x8, #4108288
	ldr	x1, [x8, #288]  // sel notifyChanged
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 39e18 CLDSettings -setQuietObject:forKey: v32@0:8@16@24
CLDSettings_setQuietObject_forKey__39e18:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x3
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x0, L39f04
	ldr	x0, [x22, #8]
	adrp	x8, #4100096
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, x19
	b.eq	L39efc
	cbz	x19, L39eb8
	adrp	x8, #4104192
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L39efc
	ldr	x0, [x22, #8]
	adrp	x8, #4100096
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	adrp	x8, #4104192
	ldr	x22, [x8, #1048]  // sel removeObjectForKey:
	b	L39ed0
L39eb8:
	ldr	x0, [x22, #8]
	adrp	x8, #4104192
	ldr	x22, [x8, #1048]  // sel removeObjectForKey:
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
L39ed0:
	adrp	x23, #4161536
	add	x23, x23, #3624
	mov	x0, x23
	bl	imp_os_unfair_lock_lock
	adrp	x8, #4161536
	ldr	x0, [x8, #3616]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_os_unfair_lock_unlock
L39efc:
	mov	x0, x21
	bl	imp_objc_release
L39f04:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 39f24 CLDSettings -flush v16@0:8
CLDSettings_flush_39f24:
	ldr	x0, [x0, #8]
	adrp	x8, #4108288
	ldr	x1, [x8, #280]  // sel synchronize
	b	imp_objc_msgSend

// @function 39f34 CLDSettings -registerDefaults: v24@0:8@16
CLDSettings_registerDefaults__39f34:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x0, [x0, #8]
	adrp	x8, #4100096
	ldr	x1, [x8, #2760]  // sel registerDefaults:
	bl	imp_objc_msgSend
	adrp	x19, #4161536
	add	x19, x19, #3624
	mov	x0, x19
	bl	imp_os_unfair_lock_lock
	adrp	x8, #4161536
	ldr	x0, [x8, #3616]
	adrp	x8, #4104192
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_os_unfair_lock_unlock

// @function 39f84 CLDSettings -exportAll @16@0:8
CLDSettings_exportAll_39f84:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #432
	mov	x19, x0
	adrp	x8, #3747840
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #4124672
	ldr	x0, [x8, #2912]
	adrp	x8, #4104192
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	str	x19, [sp, #8]
	ldr	x0, [x19, #8]
	adrp	x8, #3747840
	ldr	x8, [x8, #256]
	ldr	x2, [x8]
	adrp	x8, #4108288
	ldr	x1, [x8, #320]  // sel volatileDomainForName:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	adrp	x8, #4096000
	ldr	x19, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L3a110
	mov	x23, x0
	ldr	x8, [sp, #112]
	ldr	x22, [x8]
L3a03c:
	mov	x21, #0
	adrp	x8, #4100096
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	nop
	ldr	x25, [x8, #656]
L3a050:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L3a068
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L3a068:
	ldr	x8, [sp, #104]
	ldr	x26, [x8, x21, lsl #3]
	mov	x0, x26
	bl	sub_3a290
	cbz	w0, L3a0e4
	mov	x0, x20
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	sub_3a4e0
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	cbz	w28, L3a0e4
	mov	x0, x20
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [sp, #24]
	mov	x1, x25
	mov	x2, x27
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
L3a0e4:
	add	x21, x21, #1
	cmp	x21, x23
	b.lo	L3a050
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L3a03c
L3a110:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, #8]
	adrp	x8, #4104192
	ldr	x1, [x8, #328]  // sel persistentDomainForName:
	adrp	x2, #3854336  // str "com.claudetok.ios.settings"
	add	x2, x2, #3712
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L3a240
	mov	x23, x0
	ldr	x8, [sp, #48]
	ldr	x21, [x8]
	str	x19, [sp, #16]
L3a16c:
	mov	x19, #0
	adrp	x8, #4100096
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	nop
	ldr	x25, [x8, #656]
L3a180:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L3a198
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L3a198:
	ldr	x8, [sp, #40]
	ldr	x26, [x8, x19, lsl #3]
	mov	x0, x26
	bl	sub_3a290
	cbz	w0, L3a214
	mov	x0, x22
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	sub_3a4e0
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	cbz	w28, L3a214
	mov	x0, x22
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [sp, #24]
	mov	x1, x25
	mov	x2, x27
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
L3a214:
	add	x19, x19, #1
	cmp	x19, x23
	b.lo	L3a180
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x22
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L3a16c
L3a240:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3743744
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L3a28c
	ldr	x0, [sp, #24]
	add	sp, sp, #432
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L3a28c:
	bl	imp___stack_chk_fail

// @function 3a7d4 CLDSettings -importAll: Q24@0:8@16
CLDSettings_importAll__3a7d4:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x20, x0
	adrp	x8, #3743744
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #4096000
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L3a91c
	mov	x23, x0
	mov	x21, #0
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
L3a850:
	mov	x22, #0
	adrp	x8, #4100096
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #4096000
	ldr	x25, [x8, #2848]  // sel setObject:forKey:
L3a864:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L3a87c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L3a87c:
	ldr	x8, [sp, #24]
	ldr	x27, [x8, x22, lsl #3]
	mov	x0, x19
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	bl	sub_3a290
	cbz	w0, L3a8d0
	mov	x0, x26
	bl	sub_3a4e0
	cbz	w0, L3a8d0
	ldr	x0, [x20, #8]
	mov	x1, x25
	mov	x2, x26
	mov	x3, x27
	bl	imp_objc_msgSend
	add	x21, x21, #1
L3a8d0:
	mov	x0, x26
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x22, x23
	b.lo	L3a864
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x19
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L3a850
	cbz	x21, L3a920
	adrp	x8, #4104192
	ldr	x1, [x8, #288]  // sel notifyChanged
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L3a920
L3a91c:
	mov	x21, #0
L3a920:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3743744
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L3a964
	mov	x0, x21
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret
L3a964:
	bl	imp___stack_chk_fail

// @function 3a968 CLDSettings -.cxx_destruct v16@0:8
CLDSettings__cxx_destruct_3a968:
	add	x0, x0, #8
	mov	x1, #0
	b	imp_objc_storeStrong
