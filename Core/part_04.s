// @function 402fc   
sub_402fc:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #3719168
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x0, #3833856  // str "CLDRegistry"
	add	x0, x0, #3392
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #3833856  // str "shared"
	add	x0, x0, #3424
	bl	imp_NSSelectorFromString
	mov	x22, x0
	adrp	x0, #3833856  // str "currentUID"
	add	x0, x0, #3456
	bl	imp_NSSelectorFromString
	mov	x19, x0
	adrp	x8, #4071424
	ldr	x21, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L40390
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L40394
L40390:
	mov	x20, #0
L40394:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L403c4
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L403c8
L403c4:
	mov	x21, #0
L403c8:
	adrp	x8, #4096000
	ldr	x0, [x8, #2904]
	adrp	x8, #4075520
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x26, #4096000
	ldr	x0, [x26, #2632]
	adrp	x8, #4071424
	ldr	x19, [x8, #2928]  // sel class
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4071424
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4071424
	ldr	x23, [x8, #2944]  // sel length
	cbz	w0, L40460
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L40460
	adrp	x8, #4071424
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3833856  // str "cld.betaGate.uid"
	add	x3, x3, #3488
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	b	L404b8
L40460:
	adrp	x8, #4071424
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3833856  // str "cld.betaGate.uid"
	add	x2, x2, #3488
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x26, #2632]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x25, xzr, ne
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
L404b8:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L406b8
	adrp	x8, #4096000
	ldr	x20, [x8, #2952]
	nop
	ldr	x0, [x8, #2792]
	adrp	x8, #4071424
	ldr	x1, [x8, #3944]  // sel URLWithString:
	adrp	x2, #3833856  // str "https://skytok.site/account/beta-check"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4075520
	ldr	x1, [x8, #768]  // sel setHTTPMethod:
	adrp	x2, #3817472  // str "POST"
	add	x2, x2, #2144
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4075520
	ldr	x1, [x8, #776]  // sel setTimeoutInterval:
	fmov	d0, #20.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4075520
	ldr	x22, [x8, #784]  // sel setValue:forHTTPHeaderField:
	adrp	x2, #3817472  // str "application/json"
	add	x2, x2, #2176
	adrp	x3, #3817472  // str "Content-Type"
	add	x3, x3, #2208
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	sub_220f7c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L405b8
	adrp	x3, #3833856  // str "x-skytok-verify"
	add	x3, x3, #3136
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
L405b8:
	adrp	x8, #4096000
	ldr	x22, [x8, #2960]
	adrp	x8, #3817472  // str "uid"
	add	x8, x8, #2048
	stp	x8, x19, [sp, #8]
	adrp	x8, #4096000
	ldr	x0, [x8, #2584]
	adrp	x8, #4071424
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #16
	add	x3, sp, #8
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #792]  // sel dataWithJSONObject:options:error:
	mov	x0, x22
	mov	x2, x23
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #800]  // sel setHTTPBody:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4096000
	ldr	x0, [x8, #2800]
	adrp	x8, #4071424
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	adrp	x3, #3784704
	add	x3, x3, #824
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4071424
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	L406d4
L406b8:
	adrp	x8, #4096000
	ldr	x0, [x8, #2560]
	adrp	x8, #4071424
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3833856  // str "beta gate: no TikTok account yet, asked later"
	add	x2, x2, #3072
	bl	imp_objc_msgSend
L406d4:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3719168
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L40710
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret
L40710:
	bl	imp___stack_chk_fail

// @function 40714   
sub_40714:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4096000
	ldr	x0, [x8, #2904]
	adrp	x8, #4075520
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_3e0f4
	mov	x21, x0
	adrp	x8, #4096000
	ldr	x0, [x8, #2632]
	adrp	x8, #4075520
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	mov	w8, #176
	adrp	x9, #3833856  // str "denied"
	add	x9, x9, #2912
	stp	x9, x8, [sp]
	adrp	x2, #3833856  // str "cld.betaGate.%@.%d"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x19, L40818
	adrp	x8, #4071424
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x0, x20
	mov	x2, x19
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4116480
	mov	w9, #1
	str	w9, [x8, #1220]
	tbnz	w21, #0, L408d4
	adrp	x8, #4096000
	ldr	x21, [x8, #2560]
	adrp	x8, #4071424
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3833856  // str "OFF \u2014 "
	add	x0, x0, #3552
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4071424
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3833856  // str "beta gate: %@"
	add	x2, x2, #3520
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	L40868
L40818:
	adrp	x8, #4075520
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4116480
	str	wzr, [x8, #1220]
	cbz	w21, L408d4
	adrp	x8, #4096000
	ldr	x0, [x8, #2560]
	adrp	x8, #4071424
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x8, #3833856  // str "allowed again (features back after relaunch)"
	add	x8, x8, #3584
	str	x8, [sp]
	adrp	x2, #3833856  // str "beta gate: %@"
	add	x2, x2, #3520
	bl	imp_objc_msgSend
L40868:
	adrp	x8, #4096000
	ldr	x0, [x8, #2616]
	adrp	x8, #4071424
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #3829760  // str "CLDSettingsDidChangeNotification"
	add	x2, x2, #3680
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	cbz	x19, L408b4
	bl	sub_3e4cc
	b	L408d4
L408b4:
	adrp	x8, #4132864
	ldr	x8, [x8, #3744]
	cbz	x8, L408d4
	adrp	x8, #4096000
	ldr	x0, [x8, #3432]
	adrp	x8, #4079616
	ldr	x1, [x8, #448]  // sel close
	bl	imp_objc_msgSend
L408d4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release

// @function 408f4   
sub_408f4:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x3
	mov	x20, x2
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #4096000
	ldr	x0, [x8, #2808]
	adrp	x8, #4071424
	ldr	x24, [x8, #2928]  // sel class
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4071424
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L409bc
	adrp	x8, #4071424
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	cbz	x19, L409c4
L4098c:
	adrp	x8, #4096000
	ldr	x0, [x8, #2960]
	adrp	x8, #4079616
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L409c8
L409bc:
	mov	x22, #0
	cbnz	x19, L4098c
L409c4:
	mov	x23, #0
L409c8:
	adrp	x8, #4096000
	ldr	x0, [x8, #2584]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L40a5c
	adrp	x8, #4075520
	ldr	x27, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3817472  // str "error"
	add	x2, x2, #1568
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4096000
	ldr	x0, [x8, #2632]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L40a64
	adrp	x2, #3817472  // str "error"
	add	x2, x2, #1568
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L40a68
L40a5c:
	mov	x24, #0
	b	L40a70
L40a64:
	mov	x24, #0
L40a68:
	mov	x0, x26
	bl	imp_objc_release
L40a70:
	adrp	x8, #3719168
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2228224
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #176
	nop
	adrp	x9, #3784704
	add	x9, x9, #856
	stp	x8, x9, [sp, #16]
	stp	x23, x24, [sp, #32]
	stp	x21, x22, [sp, #48]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x0, #3719168
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret

// @function 40b38   
sub_40b38:
	sub	sp, sp, #128
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	adrp	x25, #4096000
	ldr	x0, [x25, #2904]
	adrp	x8, #4075520
	ldr	x21, [x8, #496]  // sel standardUserDefaults
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [x20, #56]
	cmp	x8, #200
	b.ne	L40d18
	ldr	x22, [x20, #32]
	adrp	x8, #4096000
	ldr	x0, [x8, #2584]
	adrp	x8, #4071424
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4071424
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L40d14
	ldr	x0, [x20, #32]
	adrp	x8, #4075520
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3817472  // str "ok"
	add	x2, x2, #3008
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w24, L40d14
	adrp	x8, #4096000
	ldr	x0, [x8, #2872]
	adrp	x8, #4075520
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #4096000
	ldr	x0, [x8, #2632]
	adrp	x8, #4075520
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	mov	w8, #176
	adrp	x9, #3833856  // str "okAt"
	add	x9, x9, #3168
	stp	x9, x8, [sp]
	adrp	x2, #3833856  // str "cld.betaGate.%@.%d"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #464]  // sel setDouble:forKey:
	mov	x0, x19
	mov	v0.16b, v8.16b
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4096000
	ldr	x21, [x8, #2560]
	ldr	x0, [x20, #32]
	adrp	x2, #3833856  // str "role"
	add	x2, x2, #3232
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #1904]  // sel description
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3817472  // str "?"
	add	x8, x8, #1152
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #4071424
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #3833856  // str "beta gate: allowed (%@)"
	add	x2, x2, #3200
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	L40e80
L40d14:
	ldr	x8, [x20, #56]
L40d18:
	cmp	x8, #403
	b.ne	L40d4c
	ldr	x0, [x20, #40]
	adrp	x8, #4071424
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3833856  // str "no_support"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	cbz	w0, L40d48
	adrp	x0, #3833856  // str "no_support"
	add	x0, x0, #3264
	b	L40e84
L40d48:
	ldr	x8, [x20, #56]
L40d4c:
	cmp	x8, #401
	b.ne	L40d80
	ldr	x0, [x20, #40]
	adrp	x8, #4071424
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3833856  // str "verify_required"
	add	x2, x2, #2464
	bl	imp_objc_msgSend
	tbz	w0, #0, L40d7c
	adrp	x0, #3833856  // str "verify_required"
	add	x0, x0, #2464
	b	L40e84
L40d7c:
	ldr	x8, [x20, #56]
L40d80:
	cbz	x8, L40e8c
	adrp	x8, #4096000
	ldr	x0, [x8, #2872]
	adrp	x8, #4075520
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #4096000
	ldr	x0, [x8, #2632]
	adrp	x8, #4075520
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	mov	w8, #176
	adrp	x9, #3833856  // str "okAt"
	add	x9, x9, #3168
	stp	x9, x8, [sp]
	adrp	x2, #3833856  // str "cld.betaGate.%@.%d"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #464]  // sel setDouble:forKey:
	mov	x0, x19
	mov	v0.16b, v8.16b
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4096000
	ldr	x0, [x8, #2560]
	ldr	x8, [x20, #56]
	ldr	x9, [x20, #40]
	adrp	x10, #3813376  // str ""
	add	x10, x10, #2368
	cmp	x9, #0
	csel	x9, x10, x9, eq
	adrp	x10, #4071424
	ldr	x1, [x10, #2712]  // sel log:
	stp	x8, x9, [sp]
	adrp	x2, #3833856  // str "beta gate: no check on the server (%ld %@), runs on"
	add	x2, x2, #3296
	bl	imp_objc_msgSend
	bl	sub_3f630
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4071424
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3833856  // str "offline"
	add	x2, x2, #2592
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L41068
L40e80:
	mov	x0, #0
L40e84:
	bl	sub_40714
	b	L41068
L40e8c:
	adrp	x8, #4096000
	ldr	x22, [x8, #2560]
	ldr	x0, [x20, #48]
	adrp	x8, #4075520
	ldr	x1, [x8, #808]  // sel localizedDescription
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3833856  // str "no answer"
	add	x8, x8, #3360
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #4071424
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #3833856  // str "beta gate: not read (%@)"
	add	x2, x2, #3328
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, #2904]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4096000
	ldr	x0, [x8, #2872]
	adrp	x8, #4075520
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	adrp	x25, #4096000
	ldr	x0, [x25, #2632]
	adrp	x8, #4075520
	ldr	x21, [x8, #352]  // sel stringWithFormat:
	mov	w26, #176
	adrp	x8, #3833856  // str "okAt"
	add	x8, x8, #3168
	stp	x8, x26, [sp]
	adrp	x22, #3833856  // str "cld.betaGate.%@.%d"
	add	x22, x22, #2944
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4079616
	ldr	x24, [x8, #456]  // sel doubleForKey:
	mov	x0, x20
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x25, #2632]
	adrp	x23, #3825664  // str "seen"
	add	x23, x23, #1824
	stp	x23, x26, [sp]
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	fcmp	d10, #0.0
	b.ne	L41030
	ldr	x0, [x25, #2632]
	mov	w8, #176
	stp	x23, x8, [sp]
	adrp	x2, #3833856  // str "cld.betaGate.%@.%d"
	add	x2, x2, #2944
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #464]  // sel setDouble:forKey:
	mov	x0, x20
	mov	v0.16b, v8.16b
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	v10.16b, v8.16b
L41030:
	fcmp	d9, d10
	fcsel	d0, d10, d9, mi
	fsub	d0, d8, d0
	adrp	x8, #2224128
	ldr	d1, [x8, #3032]
	fcmp	d0, d1
	b.le	L41060
	bl	sub_3e0f4
	tbnz	w0, #0, L41060
	adrp	x0, #3829760  // str "offline"
	add	x0, x0, #2592
	bl	sub_40714
L41060:
	mov	x0, x20
	bl	imp_objc_release
L41068:
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	add	sp, sp, #128
	b	imp_objc_release

// @function 41090   
sub_41090:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_retain

// @function 410c0   
sub_410c0:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x3
	mov	x20, x2
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #4091904
	ldr	x0, [x8, #2808]
	adrp	x8, #4067328
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4067328
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L41194
	adrp	x8, #4067328
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x22, #0
	cbz	x19, L4119c
	cmp	x23, #200
	b.ne	L4119c
	adrp	x8, #4091904
	ldr	x0, [x8, #2960]
	adrp	x8, #4075520
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L4119c
L41194:
	mov	x22, #0
	mov	x23, #0
L4119c:
	adrp	x27, #4091904
	ldr	x0, [x27, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L412ac
	adrp	x8, #4071424
	ldr	x26, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3825664  // str "revoked"
	add	x2, x2, #480
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x27, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L4130c
	adrp	x8, #4091904
	ldr	x0, [x8, #2624]
	adrp	x8, #4067328
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4067328
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adrp	x2, #3809280  // str "SkyTokDisplayVersion"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #4091904
	ldr	x0, [x8, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L413d4
	adrp	x8, #4067328
	ldr	x25, [x8, #2944]  // sel length
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x24, #3809280  // str "2.1.67"
	add	x24, x24, #4064
	cbz	x0, L413dc
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #24
	csel	x24, x27, x24, lo
	b	L413dc
L412ac:
	cmp	x23, #404
	b.eq	L414a0
	adrp	x8, #4091904
	ldr	x24, [x8, #2560]
	adrp	x8, #4071424
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3809280  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #4067328
	ldr	x1, [x9, #2712]  // sel log:
	stp	x23, x8, [sp]
	adrp	x2, #3829760  // str "version gate: status not read (%ld %@) \u2014 keeping last known"
	add	x2, x2, #3616
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	b	L4149c
L4130c:
	adrp	x8, #4091904
	ldr	x0, [x8, #2592]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L41420
	adrp	x8, #4091904
	ldr	x0, [x8, #2624]
	adrp	x8, #4067328
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4067328
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adrp	x2, #3809280  // str "SkyTokDisplayVersion"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #4091904
	ldr	x0, [x8, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L414e0
	adrp	x8, #4067328
	ldr	x25, [x8, #2944]  // sel length
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x24, #3809280  // str "2.1.67"
	add	x24, x24, #4064
	cbz	x0, L414e8
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #24
	csel	x24, x26, x24, lo
	b	L414e8
L413d4:
	adrp	x24, #3809280  // str "2.1.67"
	add	x24, x24, #4064
L413dc:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x25, L41428
	mov	w24, #1
	b	L41450
L41420:
	mov	w24, #0
	b	L41458
L41428:
	adrp	x2, #3809280  // str "2.1.67"
	add	x2, x2, #4064
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w24, ne
	bl	imp_objc_release
L41450:
	mov	x0, x25
	bl	imp_objc_release
L41458:
	adrp	x8, #3715072
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	adrp	x8, #2224128
	ldr	d0, [x8, #1808]
	adr	x8, #220
	nop
	str	d0, [sp, #32]
	adrp	x9, #3780608
	add	x9, x9, #936
	stp	x8, x9, [sp, #40]
	strb	w24, [sp, #56]
	adrp	x0, #3715072
	ldr	x0, [x0, #808]
	add	x1, sp, #24
	bl	imp_dispatch_async
	mov	x0, x23
L4149c:
	bl	imp_objc_release
L414a0:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret
L414e0:
	adrp	x24, #3809280  // str "2.1.67"
	add	x24, x24, #4064
L414e8:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #4067328
	ldr	x24, [x8, #3928]  // sel containsObject:
	mov	x0, x23
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	tbz	w26, #0, L4152c
	mov	w24, #1
	b	L41458
L4152c:
	adrp	x2, #3809280  // str "2.1.67"
	add	x2, x2, #4064
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x24, x0
	b	L41458

// @function 41548   
sub_41548:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	ldrb	w27, [x0, #32]
	cmp	w27, #0
	cset	w22, ne
	adrp	x8, #4091904
	ldr	x0, [x8, #2904]
	adrp	x8, #4071424
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_3df60
	adrp	x28, #4112384
	ldr	w8, [x28, #1216]
	cmp	w8, #1
	cset	w23, ne
	adrp	x8, #4091904
	ldr	x20, [x8, #2576]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #4071424
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4071424
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	adrp	x8, #4067328
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4067328
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3829760  // str "cld.versionGate.lastCheck"
	add	x3, x3, #2400
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	eor	w8, w22, w23
	tbnz	w8, #0, L418a0
	adrp	x8, #4091904
	ldr	x0, [x8, #2624]
	adrp	x8, #4067328
	ldr	x20, [x8, #2912]  // sel mainBundle
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4067328
	ldr	x21, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adrp	x2, #3809280  // str "SkyTokDisplayVersion"
	add	x2, x2, #4032
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4091904
	ldr	x0, [x8, #2632]
	adrp	x8, #4067328
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4067328
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L416e8
	adrp	x8, #4067328
	ldr	x26, [x8, #2944]  // sel length
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x25, #3809280  // str "2.1.67"
	add	x25, x25, #4064
	cbz	x0, L416f0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #24
	csel	x25, x24, x25, lo
	b	L416f0
L416e8:
	adrp	x25, #3809280  // str "2.1.67"
	add	x25, x25, #4064
L416f0:
	cmp	w27, #0
	cset	w26, ne
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4067328
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3829760  // str "cld.versionGate.revoked."
	add	x0, x0, #2880
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4067328
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	mov	x0, x19
	mov	x2, x26
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	str	w27, [x28, #1216]
	adrp	x8, #4091904
	ldr	x24, [x8, #2560]
	nop
	ldr	x0, [x8, #2624]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x2, #3809280  // str "SkyTokDisplayVersion"
	add	x2, x2, #4032
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4091904
	ldr	x0, [x8, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L41800
	adrp	x8, #4067328
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x21, #3809280  // str "2.1.67"
	add	x21, x21, #4064
	cbz	x0, L41808
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #24
	csel	x21, x20, x21, lo
	b	L41808
L41800:
	adrp	x21, #3809280  // str "2.1.67"
	add	x21, x21, #4064
L41808:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3829760  // str "active again (features back after relaunch)"
	add	x8, x8, #3712
	adrp	x9, #3829760  // str "REVOKED \u2014 mod off"
	add	x9, x9, #3680
	cmp	w27, #0
	csel	x8, x9, x8, ne
	adrp	x9, #4067328
	ldr	x1, [x9, #2712]  // sel log:
	stp	x21, x8, [sp]
	adrp	x2, #3829760  // str "version gate: %@ %@"
	add	x2, x2, #3648
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4091904
	ldr	x0, [x8, #2616]
	adrp	x8, #4067328
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4075520
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #3825664  // str "CLDSettingsDidChangeNotification"
	add	x2, x2, #3680
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	w27, L418a0
	bl	sub_3e4cc
L418a0:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_release

// @function 418c4   
sub_418c4:
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #4128768
	add	x0, x0, #3760
	mov	x1, x20
	bl	imp_objc_storeStrong
	cbz	x19, L41918
	add	x8, sp, #8
	mov	x0, x19
	bl	sub_4192c
	adrp	x8, #4128768
	add	x8, x8, #3768
	ldur	q0, [sp, #8]
	str	q0, [x8]
	ldr	x9, [sp, #24]
	str	x9, [x8, #16]
L41918:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	add	sp, sp, #64
	b	imp_objc_release

// @function 4192c   
sub_4192c:
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x8
	stp	xzr, xzr, [sp, #16]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp]
	adrp	x8, #4067328
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, sp
	bl	imp_objc_msgSend
	ldr	d1, [sp, #16]
	adrp	x8, #2224128
	ldr	d2, [x8, #1712]
	fcmp	d1, d2
	b.pl	L419b4
	str	xzr, [sp, #16]
	ldr	d3, [sp, #8]
	fmov	d4, xzr
	adrp	x8, #2224128
	ldr	d0, [x8, #1888]
	fcmp	d3, d0
	b.pl	L419bc
	adrp	x8, #2224128
	ldr	q0, [x8, #3184]
	str	q0, [x19]
	nop
	ldr	d0, [x8, #3080]
	str	d0, [x19, #16]
	b	L41a90
L419b4:
	ldr	d3, [sp, #8]
	mov	v4.16b, v1.16b
L419bc:
	ldr	d0, [sp, #24]
	fmov	d5, #0.25000000
	fmax	d4, d4, d5
	fcmp	d1, d2
	fmov	d1, xzr
	fcsel	d1, d1, d4, mi
	adrp	x8, #2224128
	ldr	d2, [x8, #1624]
	fmax	d2, d3, d2
	bl	sub_4470c
	str	w0, [x19]
	ldp	d1, d0, [sp, #16]
	adrp	x8, #2224128
	ldr	d2, [x8, #1664]
	fmul	d1, d1, d2
	nop
	ldr	d2, [x8, #1864]
	bl	sub_4470c
	str	w0, [x19, #4]
	ldp	d1, d0, [sp, #16]
	adrp	x8, #2224128
	ldr	d2, [x8, #1792]
	fadd	d1, d1, d2
	fmov	d2, #1.00000000
	fmin	d1, d1, d2
	nop
	ldr	d2, [x8, #3040]
	bl	sub_4470c
	str	w0, [x19, #8]
	ldp	d1, d0, [sp, #16]
	adrp	x8, #2224128
	ldr	d2, [x8, #1656]
	fmul	d1, d1, d2
	nop
	ldr	d2, [x8, #3048]
	bl	sub_4470c
	str	w0, [x19, #12]
	ldp	d1, d0, [sp, #16]
	adrp	x8, #2224128
	ldr	d2, [x8, #2296]
	fmul	d1, d1, d2
	nop
	ldr	d2, [x8, #3056]
	bl	sub_4470c
	str	w0, [x19, #16]
	ldp	d1, d0, [sp, #16]
	adrp	x8, #2224128
	ldr	d2, [x8, #3064]
	fmul	d1, d1, d2
	nop
	ldr	d2, [x8, #3072]
	bl	sub_4470c
	str	w0, [x19, #20]
L41a90:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	add	sp, sp, #64
	ret

// @function 41ae0   
sub_41ae0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4091904
	ldr	x0, [x8, #2640]
	adrp	x8, #4067328
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #4128768
	ldr	x8, [x9, #3792]
	str	x0, [x9, #3792]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 41d7c   
sub_41d7c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #464
	adrp	x8, #3715072
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	adrp	x8, #4091904
	ldr	x0, [x8, #2992]
	adrp	x8, #4071424
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4071424
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4067328
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #128
	sub	x3, x29, #224
	mov	x0, x22
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L41fdc
	mov	x23, x0
	mov	x21, #0
	ldr	x8, [sp, #144]
	ldr	x24, [x8]
	adrp	x25, #4091904
	stp	x24, x22, [sp, #8]
L41e34:
	mov	x26, #0
	adrp	x8, #4067328
	ldr	x27, [x8, #2928]  // sel class
	nop
	ldr	x28, [x8, #2936]
	adrp	x8, #4071424
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x28, [sp, #24]
	stp	x27, x23, [sp, #40]
L41e58:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L41e70
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L41e70:
	ldr	x8, [sp, #136]
	ldr	x19, [x8, x26, lsl #3]
	ldr	x0, [x25, #3000]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L41fa0
	str	x26, [sp, #56]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	mov	x0, x19
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	add	x2, sp, #64
	add	x3, sp, #192
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L41f88
	mov	x27, x0
	ldr	x8, [sp, #80]
	ldr	x23, [x8]
L41ee4:
	mov	x24, #0
	adrp	x8, #4071424
	ldr	x28, [x8, #968]  // sel isKeyWindow
	adrp	x8, #4075520
	ldr	x19, [x8, #560]  // sel traitCollection
	nop
	ldr	x25, [x8, #568]
L41f00:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L41f18
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L41f18:
	ldr	x8, [sp, #72]
	ldr	x22, [x8, x24, lsl #3]
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L41f5c
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
L41f5c:
	add	x24, x24, #1
	cmp	x24, x27
	b.lo	L41f00
	add	x2, sp, #64
	add	x3, sp, #192
	mov	x0, x26
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L41ee4
L41f88:
	mov	x0, x26
	bl	imp_objc_release
	ldp	x24, x22, [sp, #8]
	ldp	x23, x26, [sp, #48]
	adrp	x25, #4091904
	ldp	x28, x27, [sp, #32]
L41fa0:
	add	x26, x26, #1
	cmp	x26, x23
	b.lo	L41e58
	add	x2, sp, #128
	sub	x3, x29, #224
	mov	x0, x22
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L41e34
	mov	x0, x22
	bl	imp_objc_release
	cbnz	x21, L4203c
	b	L41fe4
L41fdc:
	mov	x0, x22
	bl	imp_objc_release
L41fe4:
	adrp	x8, #4091904
	ldr	x0, [x8, #3368]
	adrp	x8, #4071424
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4071424
	ldr	x1, [x8, #560]  // sel traitCollection
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4071424
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L4203c:
	cmp	x21, #1
	cset	w0, eq
	ldur	x8, [x29, #-96]
	adrp	x9, #3710976
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L4207c
	add	sp, sp, #464
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L4207c:
	bl	imp___stack_chk_fail

// @function 42860   
sub_42860:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4087808
	ldr	x0, [x8, #2768]
	adrp	x8, #4063232
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x19, #4124672
	ldr	x8, [x19, #3808]
	str	x0, [x19, #3808]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #3808]
	adrp	x8, #4063232
	ldr	x1, [x8, #3832]  // sel setCountLimit:
	mov	w2, #120
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 428b0   
sub_428b0:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #4067328
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	mov	w23, #0
	ldr	w8, [x19, #56]
	fmov	d8, xzr
	adrp	x24, #4067328
	adrp	x25, #4067328
	adrp	x26, #4087808
	adrp	x27, #2220032
	add	x27, x27, #3200
	fmov	d9, #0.50000000
	fmov	d10, #1.00000000
L42910:
	cmp	w8, #1
	b.lt	L429a4
	mov	w28, #0
	ldr	x20, [x24, #3680]
	ldr	x21, [x25, #2264]
L42924:
	ldr	x9, [x19, #40]
	madd	w10, w23, w8, w28
	ldrb	w9, [x9, w10, sxtw]
	cmp	w9, #110
	b.lo	L42998
	ldr	d1, [x19, #48]
	cmp	w9, #200
	cset	w8, hi
	ldr	d0, [x27, w8, uxtw #3]
	fmul	d2, d0, d1
	ldr	x0, [x26, #3200]
	scvtf	d0, w28
	fmul	d0, d1, d0
	fsub	d3, d1, d2
	fmul	d3, d3, d9
	fadd	d0, d0, d3
	fmul	d1, d1, d8
	fadd	d1, d1, d3
	mov	x1, x20
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	w8, [x19, #56]
L42998:
	add	w28, w28, #1
	cmp	w28, w8
	b.lt	L42924
L429a4:
	fadd	d8, d8, d10
	add	w23, w23, #1
	cmp	w23, #13
	b.ne	L42910
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret

// @function 42ea4   
sub_42ea4:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x8
	adrp	x8, #4124672
	ldr	x8, [x8, #3760]
	cbz	x8, L42ee4
	adrp	x8, #4124672
	add	x8, x8, #3768
	ldr	q0, [x8]
	ldr	x8, [x8, #16]
	str	x8, [x19, #16]
	str	q0, [x19]
	b	L4312c
L42ee4:
	sub	x8, x0, #1
	cmp	x8, #6
	b.hi	L42f20
	adrp	x9, #2220032
	add	x9, x9, #3328
	adr	x10, #16
	ldrb	w11, [x9, x8]
	add	x10, x10, x11, lsl #2
	br	x10
	adrp	x8, #2220032
	ldr	q0, [x8, #3280]
	str	q0, [x19]
	nop
	ldr	d0, [x8, #3120]
	b	L43128
L42f20:
	adrp	x8, #2220032
	ldr	q0, [x8, #3296]
	str	q0, [x19]
	nop
	ldr	d0, [x8, #3128]
	b	L43128
	adrp	x8, #2220032
	ldr	q0, [x8, #3264]
	str	q0, [x19]
	nop
	ldr	d0, [x8, #3112]
	b	L43128
	adrp	x8, #2220032
	ldr	q0, [x8, #3248]
	str	q0, [x19]
	nop
	ldr	d0, [x8, #3104]
	b	L43128
	adrp	x8, #2220032
	ldr	q0, [x8, #3232]
	str	q0, [x19]
	nop
	ldr	d0, [x8, #3096]
	b	L43128
	mov	w21, #40948
	movk	w21, #111, lsl #16
	str	w21, [sp, #12]
	adrp	x8, #4087808
	ldr	x0, [x8, #2568]
	adrp	x8, #4063232
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4063232
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3805184  // str "accent.custom"
	add	x2, x2, #3968
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4087808
	ldr	x0, [x8, #2632]
	adrp	x8, #4063232
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4063232
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L43040
	adrp	x8, #4083712
	ldr	x0, [x8, #3448]
	adrp	x8, #4067328
	ldr	x1, [x8, #576]  // sel scannerWithString:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4067328
	ldr	x1, [x8, #584]  // sel scanHexInt:
	add	x2, sp, #12
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	w21, [sp, #12]
L43040:
	adrp	x8, #4083712
	ldr	x0, [x8, #2640]
	adrp	x8, #4063232
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x8, x19
	bl	sub_4192c
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	L4312c
	adrp	x0, #3825664  // str "primary"
	add	x0, x0, #192
	mov	w1, #40948
	movk	w1, #111, lsl #16
	bl	sub_43964
	str	w0, [x19]
	adrp	x0, #3825664  // str "primaryContainer"
	add	x0, x0, #224
	mov	w1, #58620
	movk	w1, #182, lsl #16
	bl	sub_43964
	str	w0, [x19, #4]
	adrp	x0, #3825664  // str "onPrimaryContainer"
	add	x0, x0, #256
	mov	w1, #10829
	movk	w1, #15, lsl #16
	bl	sub_43964
	str	w0, [x19, #8]
	adrp	x0, #3825664  // str "background"
	add	x0, x0, #288
	mov	w1, #3608
	movk	w1, #8, lsl #16
	bl	sub_43964
	str	w0, [x19, #12]
	adrp	x0, #3825664  // str "surface"
	add	x0, x0, #320
	mov	w1, #6954
	movk	w1, #17, lsl #16
	bl	sub_43964
	str	w0, [x19, #16]
	adrp	x0, #3825664  // str "surfaceVariant"
	add	x0, x0, #352
	mov	w1, #9014
	movk	w1, #23, lsl #16
	bl	sub_43964
	str	w0, [x19, #20]
	b	L4312c
	adrp	x8, #2215936
	ldr	q0, [x8, #3216]
	str	q0, [x19]
	nop
	ldr	d0, [x8, #3088]
L43128:
	str	d0, [x19, #16]
L4312c:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 43768   
sub_43768:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4083712
	ldr	x0, [x8, #2568]
	adrp	x8, #4059136
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4059136
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3801088  // str "theme.custom"
	add	x2, x2, #3840
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4083712
	ldr	x0, [x8, #2584]
	adrp	x8, #4059136
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4059136
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x20, xzr, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 43964   
sub_43964:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x1
	mov	x20, x0
	str	w1, [sp, #12]
	bl	imp_objc_retain
	mov	x21, x0
	bl	sub_43768
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4063232
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	add	x1, sp, #12
	mov	x0, x20
	mov	x2, #0
	bl	sub_43d70
	ldr	w8, [sp, #12]
	cmp	w0, #0
	csel	w19, w8, w19, ne
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 43d70   
sub_43d70:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x20, x2
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x25, #4083712
	ldr	x0, [x25, #2632]
	adrp	x8, #4059136
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4059136
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L440c4
	adrp	x26, #4083712
	ldr	x0, [x26, #2736]
	adrp	x8, #4063232
	ldr	x1, [x8, #2472]  // sel whitespaceCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4059136
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4063232
	ldr	x1, [x8, #3664]  // sel uppercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4063232
	ldr	x23, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3825664  // str "#"
	add	x2, x2, #384
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L43e80
	adrp	x8, #4063232
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x24
L43e80:
	adrp	x2, #3825664  // str "0X"
	add	x2, x2, #416
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L43ec4
	adrp	x8, #4063232
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x22
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x23
L43ec4:
	ldr	x0, [x26, #2736]
	adrp	x8, #4067328
	ldr	x1, [x8, #176]  // sel characterSetWithCharactersInString:
	adrp	x2, #3825664  // str "0123456789ABCDEF"
	add	x2, x2, #448
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4059136
	ldr	x1, [x8, #3888]  // sel invertedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4059136
	ldr	x24, [x8, #2944]  // sel length
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L440cc
	adrp	x8, #4067328
	ldr	x1, [x8, #592]  // sel rangeOfCharacterFromSet:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	b.ne	L440cc
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L44018
	ldr	x8, [x25, #2632]
	str	x8, [sp, #64]
	adrp	x8, #4067328
	ldr	x26, [x8, #600]  // sel characterAtIndex:
	mov	x0, x22
	mov	x1, x26
	mov	x2, #0
	bl	imp_objc_msgSend
	str	x0, [sp, #56]
	mov	x0, x22
	mov	x1, x26
	mov	x2, #0
	bl	imp_objc_msgSend
	str	x0, [sp, #48]
	mov	x0, x22
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x22
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x22
	mov	x1, x26
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x22
	mov	x1, x26
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #4063232
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x28, x0, [sp, #32]
	stp	x25, x27, [sp, #16]
	ldr	x9, [sp, #48]
	ldp	x8, x0, [sp, #56]
	stp	x8, x9, [sp]
	adrp	x2, #3825664  // str "%C%C%C%C%C%C"
	add	x2, x2, #480
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x25
L44018:
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #6
	b.eq	L44040
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #8
	b.ne	L440cc
L44040:
	str	xzr, [sp, #72]
	adrp	x8, #4079616
	ldr	x0, [x8, #3448]
	adrp	x8, #4063232
	ldr	x1, [x8, #576]  // sel scannerWithString:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4063232
	ldr	x1, [x8, #608]  // sel scanHexLongLong:
	add	x2, sp, #72
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #8
	b.ne	L440d4
	cbz	x21, L440a4
	ldr	x8, [sp, #72]
	lsr	x8, x8, #8
	str	w8, [x21]
L440a4:
	cbz	x20, L440ec
	ldrb	w8, [sp, #72]
	ucvtf	d0, x8
	adrp	x8, #2211840
	ldr	d1, [x8, #3168]
	fdiv	d0, d0, d1
	str	d0, [x20]
	b	L440ec
L440c4:
	mov	w20, #0
	b	L44100
L440cc:
	mov	w20, #0
	b	L440f0
L440d4:
	cbz	x21, L440e0
	ldr	x8, [sp, #72]
	str	w8, [x21]
L440e0:
	cbz	x20, L440ec
	mov	x8, #4607182418800017408
	str	x8, [x20]
L440ec:
	mov	w20, #1
L440f0:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L44100:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	ret

// @function 4470c   
sub_4470c:
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	stp	xzr, xzr, [sp, #16]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp]
	adrp	x8, #4079616
	ldr	x0, [x8, #2696]
	fmov	d4, xzr
	fmax	d1, d1, d4
	fmov	d3, #1.00000000
	fminnm	d1, d1, d3
	fmax	d2, d2, d4
	fminnm	d2, d2, d3
	adrp	x8, #4055040
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4059136
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, sp
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	d0, [sp, #24]
	adrp	x8, #2211840
	ldr	d1, [x8, #3168]
	fmul	d0, d0, d1
	fcvtas	x8, d0
	ldr	d0, [sp, #16]
	fmul	d0, d0, d1
	fcvtas	x9, d0
	lsl	w9, w9, #8
	orr	w8, w9, w8, lsl #16
	ldr	d0, [sp, #8]
	fmul	d0, d0, d1
	fcvtas	x9, d0
	orr	w0, w8, w9
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	add	sp, sp, #64
	ret

// @function 447cc   
sub_447cc:
	sub	sp, sp, #288
	stp	d11, d10, [sp, #160]
	stp	d9, d8, [sp, #176]
	stp	x28, x27, [sp, #192]
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	adrp	x8, #3702784
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #3821568  // str "VNGenerateForegroundInstanceMaskRequest"
	add	x0, x0, #512
	bl	imp_NSClassFromString
	mov	x27, #0
	cbz	x19, L44c94
	mov	x23, x0
	cbz	x0, L44c94
	adrp	x8, #4079616
	ldr	x0, [x8, #2936]
	adrp	x8, #4063232
	ldr	x1, [x8, #616]  // sel defaultFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4059136
	ldr	x1, [x8, #712]  // sel setScale:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	adrp	x8, #4059136
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4079616
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	mov	x21, x0
	adrp	x8, #4059136
	ldr	x24, [x8, #696]  // sel size
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4059136
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3702784
	ldr	x8, [x8, #760]
	str	x8, [sp, #96]
	adrp	x8, #2211840
	ldr	d0, [x8, #1776]
	str	d0, [sp, #104]
	adr	x8, #1372
	nop
	adrp	x9, #3706880
	add	x9, x9, #80
	stp	x8, x9, [sp, #112]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #128]
	adrp	x8, #4059136
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #96
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #4059136
	ldr	x22, [x8, #2136]  // sel CGImage
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L44bf0
	adrp	x8, #4079616
	ldr	x0, [x8, #3456]
	bl	imp_objc_alloc
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3702784
	ldr	x8, [x8, #784]
	ldr	x3, [x8]
	adrp	x8, #4063232
	ldr	x1, [x8, #624]  // sel initWithCGImage:options:
	mov	x0, x26
	bl	imp_objc_msgSend
	str	x0, [sp, #72]
	adrp	x8, #4055040
	ldr	x1, [x8, #3184]  // sel new
	mov	x0, x23
	bl	imp_objc_msgSend
	str	x0, [sp, #64]
	str	x0, [sp, #136]
	adrp	x8, #4079616
	ldr	x0, [x8, #2592]
	adrp	x8, #4055040
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #136
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	xzr, [sp, #88]
	adrp	x8, #4063232
	ldr	x1, [x8, #632]  // sel performRequests:error:
	add	x3, sp, #88
	ldr	x0, [sp, #72]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x0, [sp, #88]
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x22
	bl	imp_objc_release
	tbz	w23, #0, L44bf8
	adrp	x8, #4063232
	ldr	x1, [x8, #640]  // sel results
	ldr	x0, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4055040
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #3821568  // str "allInstances"
	add	x0, x0, #576
	bl	imp_NSSelectorFromString
	mov	x22, x0
	adrp	x0, #3821568  // str "generateMaskedImageOfInstances:fromRequestHandler:croppedToInstancesExtent:error:"
	add	x0, x0, #608
	bl	imp_NSSelectorFromString
	cbz	x26, L44c3c
	mov	x27, x0
	adrp	x8, #4055040
	ldr	x23, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x26
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L44c3c
	mov	x0, x26
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	tbz	w0, #0, L44c3c
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4055040
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L44ce0
	str	x28, [sp, #80]
	add	x5, sp, #80
	mov	x0, x26
	mov	x1, x27
	str	x22, [sp, #56]
	mov	x2, x22
	ldr	x3, [sp, #72]
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x22, x0
	ldr	x0, [sp, #80]
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x28
	bl	imp_objc_release
	str	x27, [sp, #48]
	cbz	x22, L44ce8
	adrp	x8, #4079616
	ldr	x0, [x8, #3464]
	adrp	x8, #4063232
	ldr	x1, [x8, #648]  // sel imageWithCVPixelBuffer:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4079616
	ldr	x0, [x8, #3472]
	adrp	x8, #4063232
	ldr	x1, [x8, #656]  // sel contextWithOptions:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4063232
	ldr	x1, [x8, #664]  // sel extent
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #4063232
	ldr	x1, [x8, #672]  // sel createCGImage:fromRect:
	mov	x0, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	str	x28, [sp, #40]
	cbz	x0, L44d34
	adrp	x8, #4079616
	ldr	x0, [x8, #2664]
	adrp	x8, #4063232
	ldr	x1, [x8, #680]  // sel imageWithCGImage:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x23
	bl	imp_CGImageRelease
	adrp	x8, #4079616
	ldr	x23, [x8, #2560]
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v9.16b, v1.16b
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4055040
	ldr	x1, [x8, #2712]  // sel log:
	stp	d10, d1, [sp, #16]
	stp	d8, d9, [sp]
	adrp	x2, #3821568  // str "lift: subject %.0fx%.0f from %.0fx%.0f"
	add	x2, x2, #704
	mov	x0, x23
	bl	imp_objc_msgSend
	b	L44d38
L44bf0:
	mov	x27, #0
	b	L44c7c
L44bf8:
	adrp	x8, #4079616
	ldr	x22, [x8, #2560]
	adrp	x8, #4059136
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4055040
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3821568  // str "lift: perform failed \u2014 %@"
	add	x2, x2, #544
	mov	x0, x22
	bl	imp_objc_msgSend
	b	L44c58
L44c3c:
	adrp	x8, #4079616
	ldr	x0, [x8, #2560]
	adrp	x8, #4055040
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3821568  // str "lift: no subject"
	add	x2, x2, #640
	bl	imp_objc_msgSend
L44c58:
	mov	x27, #0
L44c5c:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
L44c7c:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L44c94:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #3702784
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L44d58
	mov	x0, x27
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	ldp	d9, d8, [sp, #176]
	ldp	d11, d10, [sp, #160]
	add	sp, sp, #288
	b	imp_objc_autoreleaseReturnValue
L44ce0:
	mov	x27, #0
	b	L44d4c
L44ce8:
	adrp	x8, #4079616
	ldr	x22, [x8, #2560]
	adrp	x8, #4059136
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4055040
	ldr	x1, [x8, #2712]  // sel log:
	mov	x23, x0
	str	x0, [sp]
	adrp	x2, #3821568  // str "lift: mask failed \u2014 %@"
	add	x2, x2, #672
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x27, #0
	mov	x0, x23
	b	L44d44
L44d34:
	mov	x27, #0
L44d38:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x22
L44d44:
	bl	imp_objc_release
	ldp	x28, x22, [sp, #48]
L44d4c:
	mov	x0, x22
	bl	imp_objc_release
	b	L44c5c
L44d58:
	bl	imp___stack_chk_fail
	b	L44d90
	b	L44d90
	b	L44d90
	b	L44d90
	b	L44d90
	b	L44d90
	b	L44d90
	b	L44d90
	b	L44d90
	b	L44d90
	b	L44d90
	b	L44d90
	b	L44d90
L44d90:
	mov	x20, x0
	cmp	w1, #1
	b.ne	L44e10
	mov	x0, x20
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4079616
	ldr	x21, [x8, #2560]
	adrp	x8, #4059136
	ldr	x1, [x8, #576]  // sel reason
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4055040
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3821568  // str "lift: %@"
	add	x2, x2, #736
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	bl	imp_objc_end_catch
	mov	x27, #0
	b	L44c94
	mov	x20, x0
	bl	imp_objc_end_catch
L44e10:
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 44e1c   
sub_44e1c:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x20, [x0, #32]
	adrp	x8, #4059136
	ldr	x21, [x8, #696]  // sel size
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v3.16b, v1.16b
	adrp	x8, #4059136
	ldr	x1, [x8, #736]  // sel drawInRect:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	mov	v2.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_msgSend

// @function 453b8   
sub_453b8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x20, [x0, #48]
	cbz	x20, L45404
	ldr	x21, [x19, #32]
	ldp	d0, d1, [x19, #56]
	ldp	d2, d3, [x19, #72]
	fmov	d4, #1.00000000
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	adrp	x8, #4059136
	ldr	x1, [x8, #696]  // sel avatarPathForShape:inRect:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	b	L45430
L45404:
	adrp	x8, #4075520
	ldr	x20, [x8, #3200]
	ldp	d0, d1, [x19, #56]
	ldp	d2, d3, [x19, #72]
	fmov	d4, #1.00000000
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	adrp	x8, #4055040
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	mov	x0, x20
	bl	imp_objc_msgSend
L45430:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, #40]
	adrp	x8, #4055040
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	adrp	x8, #4055040
	ldr	x1, [x8, #2264]  // sel fill
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 48e28   
sub_48e28:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #4042752
	ldr	x21, [x8, #2272]  // sel setStroke
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	mov	x0, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x1, [x8, #952]  // sel setLineCapStyle:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x1, [x8, #960]  // sel setLineJoinStyle:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldr	x1, [x8, #2296]  // sel stroke
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_release

// @function 4ceac   
sub_4ceac:
	ldr	x0, [x0, #32]
	adrp	x8, #4030464
	ldr	x1, [x8, #1200]  // sel paintKnobOnly
	b	imp_objc_msgSend

// @function 4cebc   
sub_4cebc:
	ldr	x0, [x0, #32]
	adrp	x8, #4030464
	ldr	x1, [x8, #1200]  // sel paintKnobOnly
	b	imp_objc_msgSend

// @function 4cecc   
sub_4cecc:
	ldr	x0, [x0, #32]
	adrp	x8, #4030464
	ldr	x1, [x8, #1200]  // sel paintKnobOnly
	b	imp_objc_msgSend

// @function 4d5a4   
sub_4d5a4:
	ldr	x0, [x0, #32]
	adrp	x8, #4026368
	ldr	x1, [x8, #1200]  // sel paintKnobOnly
	b	imp_objc_msgSend

// @function 4d5b4   
sub_4d5b4:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #4026368
	ldr	x1, [x8, #1200]  // sel paintKnobOnly
	bl	imp_objc_msgSend
	ldrb	w8, [x19, #40]
	cbz	w8, L4d5fc
	adrp	x8, #2174976
	ldr	d0, [x8, #3376]
	add	x20, sp, #48
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	b	L4d618
L4d5fc:
	add	x20, sp, #48
	adrp	x8, #3665920
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	str	q0, [sp, #80]
L4d618:
	ldr	x8, [x19, #32]
	adrp	x9, #4046848
	ldrsw	x9, [x9, #2100]
	ldr	x0, [x8, x9]
	ldp	q1, q0, [x20, #16]
	ldr	q2, [x20]
	stp	q2, q1, [sp]
	str	q0, [sp, #32]
	adrp	x8, #4018176
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 4d658   
sub_4d658:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldrb	w8, [x0, #40]
	cbz	w8, L4d690
	adrp	x8, #2174976
	ldr	d0, [x8, #3016]
	add	x20, sp, #48
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	b	L4d6ac
L4d690:
	add	x20, sp, #48
	adrp	x8, #3665920
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	str	q0, [sp, #80]
L4d6ac:
	ldr	x8, [x19, #32]
	adrp	x9, #4046848
	ldrsw	x9, [x9, #2100]
	ldr	x0, [x8, x9]
	ldp	q1, q0, [x20, #16]
	ldr	q2, [x20]
	stp	q2, q1, [sp]
	str	q0, [sp, #32]
	adrp	x8, #4018176
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 4ec1c   
sub_4ec1c:
	ldp	x8, x2, [x0, #32]
	adrp	x9, #4042752
	ldrsw	x9, [x9, #2152]
	ldr	x8, [x8, x9]
	adrp	x9, #4014080
	ldr	x1, [x9, #3192]  // sel setText:
	mov	x0, x8
	b	imp_objc_msgSend

// @function 4f2bc   
sub_4f2bc:
	ldr	x0, [x0, #32]
	adrp	x8, #4014080
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	b	imp_objc_msgSend

// @function 4f80c   
sub_4f80c:
	sub	sp, sp, #128
	stp	d15, d14, [sp, #16]
	stp	d13, d12, [sp, #32]
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	v11.16b, v3.16b
	mov	v12.16b, v2.16b
	mov	v14.16b, v1.16b
	mov	v15.16b, v0.16b
	fmov	d0, #0.50000000
	fmul	d0, d3, d0
	fcmp	d0, d4
	fcsel	d1, d4, d0, gt
	fmov	d2, xzr
	fmaxnm	d8, d1, d2
	fcmp	d0, d5
	fcsel	d0, d5, d0, gt
	fmaxnm	d10, d0, d2
	mov	v0.16b, v15.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v12.16b
	bl	imp_CGRectGetMinX
	str	d0, [sp]
	mov	v0.16b, v15.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxX
	mov	v13.16b, v0.16b
	mov	v0.16b, v15.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinY
	mov	v9.16b, v0.16b
	mov	v0.16b, v15.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxY
	mov	v12.16b, v0.16b
	adrp	x8, #4034560
	ldr	x0, [x8, #3200]
	adrp	x8, #4014080
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	d11, [sp]
	fadd	d0, d8, d11
	str	d0, [sp, #8]
	adrp	x8, #4014080
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	fsub	d15, d13, d8
	adrp	x8, #4014080
	ldr	x20, [x8, #2280]  // sel addLineToPoint:
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v15.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	fadd	d14, d8, d9
	adrp	x8, #4018176
	ldr	x21, [x8, #80]  // sel addArcWithCenter:radius:startAngle:endAngle:clockwise:
	adrp	x8, #2166784
	ldr	d3, [x8, #1704]
	fmov	d4, xzr
	mov	x0, x19
	mov	x1, x21
	mov	v0.16b, v15.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v8.16b
	mov	w2, #1
	bl	imp_objc_msgSend
	fsub	d9, d12, d10
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v13.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	fsub	d0, d13, d10
	adrp	x8, #2166784
	ldr	d13, [x8, #2312]
	fmov	d3, xzr
	mov	x0, x19
	mov	x1, x21
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v4.16b, v13.16b
	mov	w2, #1
	bl	imp_objc_msgSend
	fadd	d15, d10, d11
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v15.16b
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	adrp	x8, #2166784
	ldr	d12, [x8, #2032]
	mov	x0, x19
	mov	x1, x21
	mov	v0.16b, v15.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v13.16b
	mov	v4.16b, v12.16b
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v1.16b, v14.16b
	bl	imp_objc_msgSend
	adrp	x8, #2166784
	ldr	d4, [x8, #2320]
	mov	x0, x19
	mov	x1, x21
	ldr	d0, [sp, #8]
	mov	v1.16b, v14.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v12.16b
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4018176
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	ldp	d15, d14, [sp, #16]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue

// @function 4fa4c   
sub_4fa4c:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	v8.16b, v0.16b
	mov	x19, x1
	mov	x20, x0
	stp	xzr, xzr, [sp, #48]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp, #32]
	stp	xzr, xzr, [sp, #16]
	stp	x8, xzr, [sp]
	adrp	x8, #4014080
	ldr	x21, [x8, #1808]  // sel getRed:green:blue:alpha:
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	add	x2, sp, #56
	add	x3, sp, #48
	add	x4, sp, #40
	add	x5, sp, #32
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, sp
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4034560
	ldr	x0, [x8, #2696]
	ldr	d0, [sp, #56]
	ldp	d2, d1, [sp, #16]
	fsub	d1, d1, d0
	fmul	d1, d1, d8
	fadd	d0, d0, d1
	ldr	d1, [sp, #48]
	fsub	d2, d2, d1
	fmul	d2, d2, d8
	fadd	d1, d1, d2
	ldr	d2, [sp, #40]
	ldp	d4, d3, [sp]
	fsub	d3, d3, d2
	fmul	d3, d3, d8
	fadd	d2, d2, d3
	ldr	d3, [sp, #32]
	fsub	d4, d4, d3
	fmul	d4, d4, d8
	fadd	d3, d3, d4
	adrp	x8, #4014080
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue

// @function 4fc64   
sub_4fc64:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #4038656
	ldrsw	x9, [x9, #2132]
	ldr	x0, [x8, x9]
	adrp	x8, #4014080
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldrb	w8, [x19, #48]
	cbnz	w8, L4fcec
	ldr	x8, [x19, #40]
	cbz	x8, L4fcec
	cmp	x8, #1
	cset	w8, eq
	adrp	x9, #2170880
	add	x9, x9, #160
	ldr	d0, [x9, w8, uxtw #3]
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #4009984
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
L4fcec:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 4fe74   
sub_4fe74:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #4038656
	ldrsw	x9, [x9, #2132]
	ldr	x0, [x8, x9]
	adrp	x8, #4014080
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3657728
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #4009984
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 4fee4   
sub_4fee4:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #4038656
	ldrsw	x9, [x9, #2132]
	ldr	x0, [x8, x9]
	adrp	x8, #4014080
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3657728
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #4009984
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret
