// @function c0084 CLDDownloader +shared @16@0:8
CLDDownloader_class_shared_c0084:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3608576
	ldr	x8, [x8, #3928]
	cmn	x8, #1
	b.ne	Lc00ac
Lc009c:
	adrp	x8, #3608576
	ldr	x0, [x8, #3920]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
Lc00ac:
	adrp	x0, #3608576
	add	x0, x0, #3928
	adrp	x1, #3268608
	add	x1, x1, #16
	bl	imp_dispatch_once
	b	Lc009c

// @function c00f8 CLDDownloader +noWatermarkURLForAweme: @24@0:8@16
CLDDownloader_class_noWatermarkURLForAweme__c00f8:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #896
	mov	x0, x2
	adrp	x8, #3194880
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	adrp	x8, #3559424
	ldr	x1, [x8, #2584]  // sel video
	str	x0, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Lc0368
	adrp	x8, #3551232
	ldr	x25, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3350528  // str "bitrateModels"
	add	x2, x2, #512
	str	x0, [sp, #32]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #304]
	adrp	x24, #3571712
	ldr	x0, [x24, #2592]
	adrp	x8, #3547136
	ldr	x28, [x8, #2928]  // sel class
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3547136
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #3194880
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x19, x8, ne
	bl	imp_objc_retain
	adrp	x8, #3547136
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #272
	sub	x3, x29, #240
	stp	x1, x0, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x19, [sp, #16]
	cbz	x0, Lc0370
	str	xzr, [sp, #56]
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	fmov	d9, #-1.00000000
	ldr	x19, [sp, #48]
Lc0208:
	mov	x20, #0
	adrp	x8, #3551232
	ldr	x21, [x8, #648]  // sel doubleValue
	adrp	x8, #3547136
	ldr	x8, [x8, #3520]  // sel count
	str	x8, [sp, #64]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
Lc0228:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	ldr	x9, [sp, #72]
	cmp	x8, x9
	b.eq	Lc0244
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Lc0244:
	ldr	x8, [sp, #280]
	ldr	x26, [x8, x20, lsl #3]
	mov	x0, x26
	mov	x1, x25
	adrp	x2, #3350528  // str "bitrate"
	add	x2, x2, #544
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x25
	adrp	x2, #3350528  // str "playAddr"
	add	x2, x2, #576
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	adrp	x2, #3350528  // str "URLList"
	add	x2, x2, #608
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x24, #2592]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, Lc032c
	mov	x0, x27
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	fcmp	d8, d9
	ccmp	x0, #0, #4, gt
	b.eq	Lc032c
	mov	x0, x27
	bl	imp_objc_retain
	mov	x19, x24
	mov	x24, x23
	mov	x23, x28
	mov	x28, x0
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	v9.16b, v8.16b
	str	x28, [sp, #56]
	mov	x28, x23
	mov	x23, x24
	mov	x24, x19
	ldr	x19, [sp, #48]
Lc032c:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x22, x20
	b.ne	Lc0228
	add	x2, sp, #272
	sub	x3, x29, #240
	mov	x0, x19
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lc0208
	b	Lc037c
Lc0368:
	mov	x20, #0
	b	Lc0828
Lc0370:
	str	xzr, [sp, #56]
	fmov	d9, #-1.00000000
	ldr	x19, [sp, #48]
Lc037c:
	mov	x25, x28
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	ldr	x0, [sp, #56]
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #208
	add	x3, sp, #624
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc0460
	ldr	x8, [sp, #224]
	ldr	x22, [x8]
	adrp	x8, #3551232
	adrp	x26, #3571712
	adrp	x20, #3350528  // str "http"
	add	x20, x20, #640
Lc03d0:
	mov	x27, #0
	ldr	x21, [x8, #520]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
Lc03e0:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	Lc03f8
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Lc03f8:
	ldr	x8, [sp, #216]
	ldr	x24, [x8, x27, lsl #3]
	ldr	x0, [x26, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, Lc0434
	mov	x0, x24
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	cbnz	w0, Lc04a4
Lc0434:
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	Lc03e0
	add	x2, sp, #208
	add	x3, sp, #624
	mov	x0, x19
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #3551232
	cbnz	x0, Lc03d0
Lc0460:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
Lc0478:
	adrp	x8, #3559424
	ldr	x1, [x8, #2592]  // sel downloadNoWatermarkURL
	ldr	x0, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Lc04f4
	mov	w26, #0
	mov	x19, x21
	b	Lc0518
Lc04a4:
	adrp	x8, #3571712
	ldr	x0, [x8, #2560]
	adrp	x8, #1703936
	ldr	d0, [x8, #2344]
	adrp	x8, #3547136
	ldr	x1, [x8, #2712]  // sel log:
	fdiv	d0, d9, d0
	str	d0, [sp]
	adrp	x2, #3350528  // str "download: best quality %.0f kbps"
	add	x2, x2, #672
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	b	Lc0820
Lc04f4:
	adrp	x8, #3571712
	ldr	x0, [x8, #3320]
	adrp	x8, #3551232
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w26, #1
Lc0518:
	str	x19, [sp, #600]
	adrp	x8, #3559424
	ldr	x1, [x8, #2600]  // sel h264URL
	ldr	x0, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Lc0548
	mov	w27, #0
	mov	x22, x20
	b	Lc056c
Lc0548:
	adrp	x8, #3571712
	ldr	x0, [x8, #3320]
	adrp	x8, #3551232
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w27, #1
Lc056c:
	str	x22, [sp, #608]
	adrp	x8, #3559424
	ldr	x1, [x8, #2608]  // sel playURL
	ldr	x0, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, Lc059c
	mov	w28, #0
	mov	x25, x23
	b	Lc05c0
Lc059c:
	adrp	x8, #3571712
	ldr	x0, [x8, #3320]
	adrp	x8, #3551232
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w28, #1
Lc05c0:
	str	x25, [sp, #616]
	adrp	x8, #3571712
	ldr	x0, [x8, #2592]
	adrp	x8, #3547136
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #600
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	w28, Lc05f8
	mov	x0, x25
	bl	imp_objc_release
Lc05f8:
	mov	x0, x23
	bl	imp_objc_release
	cbz	w27, Lc060c
	mov	x0, x22
	bl	imp_objc_release
Lc060c:
	mov	x0, x20
	bl	imp_objc_release
	cbz	w26, Lc0620
	mov	x0, x19
	bl	imp_objc_release
Lc0620:
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3547136
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #144
	add	x3, sp, #472
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc07e0
	ldr	x8, [sp, #160]
	ldr	x22, [x8]
	adrp	x23, #3547136
	adrp	x26, #3547136
	adrp	x27, #3559424
	adrp	x28, #3571712
	adrp	x19, #3350528  // str "http"
	add	x19, x19, #640
	str	x20, [sp, #40]
Lc0684:
	mov	x24, #0
	ldr	x9, [x23, #2928]
	ldr	x8, [x26, #2936]
	stp	x8, x9, [sp, #64]
	ldr	x9, [x27, #2616]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x9, x8, [sp, #48]
Lc06a4:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	Lc06bc
	mov	x0, x21
	bl	imp_objc_enumerationMutation
Lc06bc:
	ldr	x8, [sp, #152]
	ldr	x25, [x8, x24, lsl #3]
	ldr	x0, [x28, #3320]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lc07b4
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	mov	x0, x25
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #80
	add	x3, sp, #344
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc079c
	ldr	x8, [sp, #96]
	ldr	x28, [x8]
Lc0728:
	mov	x20, #0
	adrp	x8, #3551232
	ldr	x26, [x8, #520]  // sel hasPrefix:
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
Lc073c:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	Lc0754
	mov	x0, x25
	bl	imp_objc_enumerationMutation
Lc0754:
	ldr	x8, [sp, #88]
	ldr	x27, [x8, x20, lsl #3]
	mov	x0, x27
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lc0800
	add	x20, x20, #1
	cmp	x23, x20
	b.ne	Lc073c
	add	x2, sp, #80
	add	x3, sp, #344
	mov	x0, x25
	ldr	x20, [sp, #40]
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lc0728
Lc079c:
	mov	x0, x25
	bl	imp_objc_release
	adrp	x23, #3547136
	adrp	x26, #3547136
	adrp	x27, #3559424
	adrp	x28, #3571712
Lc07b4:
	add	x24, x24, #1
	ldr	x8, [sp, #56]
	cmp	x24, x8
	b.ne	Lc06a4
	add	x2, sp, #144
	add	x3, sp, #472
	mov	x0, x21
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lc0684
Lc07e0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
Lc07f8:
	mov	x20, #0
	b	Lc082c
Lc0800:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x21
Lc0820:
	bl	imp_objc_release
	ldr	x0, [sp, #32]
Lc0828:
	bl	imp_objc_release
Lc082c:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3194880
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc0874
	mov	x0, x20
	add	sp, sp, #896
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	imp_objc_autoreleaseReturnValue
Lc0874:
	bl	imp___stack_chk_fail
	b	Lc08a4
	b	Lc08a4
	b	Lc08a4
	b	Lc08a4
	b	Lc08c0
	b	Lc08c0
	b	Lc08c0
	b	Lc08a4
	b	Lc08a4
	b	Lc08a4
	b	Lc08c0
Lc08a4:
	mov	x19, x0
	b	Lc08dc
	b	Lc08c0
	b	Lc08c0
	b	Lc08c0
	b	Lc08c0
	b	Lc08c0
Lc08c0:
	mov	x19, x0
	cmp	w1, #1
	b.ne	Lc08dc
	mov	x0, x19
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lc0478
Lc08dc:
	cmp	w1, #1
	b.ne	Lc0954
	mov	x0, x19
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3571712
	ldr	x20, [x8, #2560]
	adrp	x8, #3551232
	ldr	x1, [x8, #576]  // sel reason
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3547136
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3350528  // str "resolve url failed: %@"
	add	x2, x2, #704
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	Lc07f8
	mov	x19, x0
	bl	imp_objc_end_catch
Lc0954:
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function c0960 CLDDownloader +expectedSizeForAweme: q24@0:8@16
CLDDownloader_class_expectedSizeForAweme__c0960:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3559424
	ldr	x22, [x8, #2584]  // sel video
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3559424
	ldr	x1, [x8, #2592]  // sel downloadNoWatermarkURL
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3559424
	ldr	x23, [x8, #2624]  // sel remoteFileSize
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, Lc0a1c
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3559424
	ldr	x1, [x8, #2608]  // sel playURL
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
Lc0a1c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
Lc0a2c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x24, #0
	b	Lc0a2c

// @function c0a60 CLDDownloader +videoURLCandidatesForAweme: @24@0:8@16
CLDDownloader_class_videoURLCandidatesForAweme__c0a60:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #1840
	mov	x0, x2
	adrp	x8, #3194880
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	str	x0, [sp, #88]
	adrp	x8, #3571712
	ldr	x0, [x8, #3936]
	adrp	x8, #3559424
	ldr	x1, [x8, #2176]  // sel orderedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]
	adrp	x22, #3571712
	ldr	x0, [x22, #2568]
	adrp	x8, #3547136
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3547136
	ldr	x21, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3325952  // str "download.res"
	add	x2, x2, #2528
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #3325952  // str "download.fps"
	add	x2, x2, #2720
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #80]
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x2, #3325952  // str "download.bitrate"
	add	x2, x2, #2912
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #72]
	mov	x0, x19
	bl	imp_objc_release
	cmp	x23, #1
	b.eq	Lc0b88
	cmp	x23, #2
	b.ne	Lc0b90
	mov	w8, #720
	b	Lc0b9c
Lc0b88:
	mov	w8, #1080
	b	Lc0b9c
Lc0b90:
	cmp	x23, #3
	mov	w8, #540
	csel	x8, x8, xzr, eq
Lc0b9c:
	str	x8, [sp, #280]
	adrp	x8, #3559424
	ldr	x1, [x8, #2584]  // sel video
	ldr	x0, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	adrp	x8, #3571712
	ldr	x0, [x8, #2784]
	adrp	x8, #3547136
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	adrp	x0, #3350528  // str "bitrateModels"
	add	x0, x0, #512
	str	x23, [sp, #56]
	bl	imp_NSSelectorFromString
	mov	x2, x0
	adrp	x8, #3547136
	ldr	x22, [x8, #2832]  // sel respondsToSelector:
	ldr	x0, [sp, #104]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3551232
	cbz	w0, Lc0c34
	ldr	x1, [x8, #1664]
	adrp	x2, #3350528  // str "bitrateModels"
	add	x2, x2, #512
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Lc0c38
Lc0c34:
	mov	x20, #0
Lc0c38:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #736]
	stp	q0, q0, [sp, #704]
	adrp	x23, #3571712
	ldr	x0, [x23, #2592]
	adrp	x8, #3547136
	ldr	x19, [x8, #2928]  // sel class
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3547136
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3194880
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x20, x8, ne
	bl	imp_objc_retain
	adrp	x8, #3547136
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #704
	add	x3, sp, #1568
	str	x0, [sp, #224]
	str	x1, [sp, #312]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x20, [sp, #64]
	cbz	x0, Lc1214
	ldr	x8, [sp, #720]
	ldr	x25, [x8]
	adrp	x27, #3350528  // str "playAddr"
	add	x27, x27, #576
	adrp	x21, #3571712
	stp	x25, x22, [sp, #208]
Lc0ccc:
	adrp	x8, #3551232
	ldr	x8, [x8, #1664]  // sel valueForKey:
	stp	x8, xzr, [sp, #296]
	adrp	x8, #3547136
	ldr	x9, [x8, #2824]  // sel integerValue
	adrp	x8, #3551232
	ldr	x10, [x8, #648]  // sel doubleValue
	adrp	x8, #3547136
	ldr	x8, [x8, #2744]  // sel numberWithDouble:
	stp	x8, x10, [sp, #192]
	adrp	x8, #3559424
	ldr	x8, [x8, #2976]  // sel decimalDigitCharacterSet
	stp	x8, x9, [sp, #128]
	adrp	x8, #3547136
	ldr	x9, [x8, #3888]  // sel invertedSet
	nop
	ldr	x8, [x8, #3896]
	stp	x8, x9, [sp, #112]
	adrp	x8, #3551232
	ldr	x8, [x8, #928]  // sel numberWithInteger:
	str	x8, [sp, #232]
	adrp	x8, #3547136
	ldr	x9, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #256]
	adrp	x8, #3547136
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #176]
Lc0d40:
	ldr	x8, [sp, #720]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	Lc0d58
	ldr	x0, [sp, #224]
	bl	imp_objc_enumerationMutation
Lc0d58:
	ldr	x8, [sp, #712]
	ldp	x1, x9, [sp, #296]
	ldr	x26, [x8, x9, lsl #3]
	mov	x0, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #296]
	adrp	x2, #3350528  // str "URLList"
	add	x2, x2, #608
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x23, #2592]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	str	x28, [sp, #288]
	tbz	w0, #0, Lc11d8
	adrp	x0, #3350528  // str "gearName"
	add	x0, x0, #736
	bl	imp_NSSelectorFromString
	ldr	x23, [sp, #288]
	mov	x2, x0
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, Lc0e0c
	mov	x0, x26
	ldr	x1, [sp, #296]
	adrp	x2, #3350528  // str "gearName"
	add	x2, x2, #736
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]
	b	Lc0e10
Lc0e0c:
	str	xzr, [sp, #264]
Lc0e10:
	adrp	x0, #3350528  // str "fps"
	add	x0, x0, #768
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, Lc0e68
	mov	x0, x26
	ldr	x1, [sp, #296]
	adrp	x2, #3350528  // str "fps"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	str	x0, [sp, #240]
	mov	x0, x20
	bl	imp_objc_release
	b	Lc0e6c
Lc0e68:
	str	xzr, [sp, #240]
Lc0e6c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #672]
	stp	q0, q0, [sp, #640]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x25, x0
	add	x2, sp, #640
	add	x3, sp, #1440
	ldr	x1, [sp, #312]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc11b8
	ldr	x8, [sp, #656]
	ldr	x27, [x8]
Lc0ea4:
	mov	x23, #0
	adrp	x8, #3551232
	ldr	x22, [x8, #520]  // sel hasPrefix:
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
Lc0eb8:
	ldr	x8, [sp, #656]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	Lc0ed0
	mov	x0, x25
	bl	imp_objc_enumerationMutation
Lc0ed0:
	ldr	x8, [sp, #648]
	ldr	x20, [x8, x23, lsl #3]
	ldr	x0, [x21, #2632]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Lc0f10
	mov	x0, x20
	mov	x1, x22
	adrp	x2, #3350528  // str "http"
	add	x2, x2, #640
	bl	imp_objc_msgSend
	cbnz	w0, Lc0f3c
Lc0f10:
	add	x23, x23, #1
	cmp	x28, x23
	b.ne	Lc0eb8
	add	x2, sp, #640
	add	x3, sp, #1440
	mov	x0, x25
	ldr	x1, [sp, #312]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lc0ea4
	b	Lc11b8
Lc0f3c:
	adrp	x8, #3350528  // str "r"
	add	x8, x8, #800
	str	x8, [sp, #1376]
	adrp	x8, #3571712
	ldr	x22, [x8, #2576]
	mov	x0, x26
	ldr	x1, [sp, #296]
	adrp	x2, #3350528  // str "bitrate"
	add	x2, x2, #544
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #1408]
	str	x20, [sp, #1416]
	adrp	x8, #3350528  // str "u"
	add	x8, x8, #832
	str	x8, [sp, #1384]
	adrp	x8, #3350528  // str "h"
	add	x8, x8, #864
	str	x8, [sp, #1392]
	adrp	x8, #3571712
	ldr	x28, [x8, #2576]
	ldr	x0, [sp, #264]
	bl	imp_objc_retain
	str	x0, [sp, #248]
	ldr	x0, [x21, #2632]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #248]
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Lc1104
	movi	v0.16b, #0
	stp	q0, q0, [sp, #800]
	stp	q0, q0, [sp, #768]
	adrp	x8, #3571712
	ldr	x0, [x8, #2736]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #248]
	ldr	x1, [sp, #112]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x2, sp, #768
	sub	x3, x29, #240
	mov	x0, x26
	ldr	x1, [sp, #312]
	mov	w4, #16
	bl	imp_objc_msgSend
	stp	x28, x27, [sp, #144]
	str	x23, [sp, #160]
	mov	x22, #0
	cbz	x0, Lc10f0
	ldr	x8, [sp, #784]
	ldr	x27, [x8]
Lc107c:
	mov	x23, #0
	adrp	x8, #3543040
	ldr	x20, [x8, #2824]  // sel integerValue
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
Lc1090:
	ldr	x8, [sp, #784]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	Lc10a8
	mov	x0, x26
	bl	imp_objc_enumerationMutation
Lc10a8:
	ldr	x8, [sp, #776]
	ldr	x0, [x8, x23, lsl #3]
	mov	x1, x20
	bl	imp_objc_msgSend
	sub	x8, x0, #240
	cmp	x8, #4081
	ccmp	x22, x0, #0, lo
	csel	x22, x0, x22, lt
	add	x23, x23, #1
	cmp	x28, x23
	b.ne	Lc1090
	add	x2, sp, #768
	sub	x3, x29, #240
	mov	x0, x26
	ldr	x1, [sp, #312]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lc107c
Lc10f0:
	mov	x0, x26
	bl	imp_objc_release
	ldp	x27, x23, [sp, #152]
	ldr	x28, [sp, #144]
	b	Lc1108
Lc1104:
	mov	x22, #0
Lc1108:
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #232]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #1424]
	adrp	x8, #3346432  // str "f"
	add	x8, x8, #896
	str	x8, [sp, #1400]
	adrp	x8, #3567616
	ldr	x0, [x8, #2576]
	ldp	x1, x2, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #1432]
	adrp	x8, #3567616
	ldr	x0, [x8, #2584]
	add	x2, sp, #1408
	add	x3, sp, #1376
	ldr	x1, [sp, #184]
	mov	w4, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldp	x0, x1, [sp, #168]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
Lc11b8:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldp	x25, x22, [sp, #208]
	adrp	x23, #3567616
	adrp	x27, #3346432  // str "playAddr"
	add	x27, x27, #576
Lc11d8:
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x8, [sp, #304]
	add	x8, x8, #1
	str	x8, [sp, #304]
	ldr	x9, [sp, #256]
	cmp	x8, x9
	b.ne	Lc0d40
	add	x2, sp, #704
	add	x3, sp, #1568
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #312]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lc0ccc
Lc1214:
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
Lc1224:
	adrp	x8, #3567616
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #576]
	stp	q0, q0, [sp, #608]
	ldr	x0, [sp, #168]
	bl	imp_objc_retain
	adrp	x8, #3543040
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #576
	add	x3, sp, #1248
	str	x0, [sp, #296]
	str	x1, [sp, #312]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc13ac
	ldr	x8, [sp, #592]
	ldr	x19, [x8]
Lc1280:
	mov	x20, #0
	adrp	x8, #3547136
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #3543040
	ldr	x23, [x8, #2824]  // sel integerValue
	nop
	ldr	x24, [x8, #3936]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
Lc12a4:
	ldr	x8, [sp, #592]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	Lc12bc
	ldr	x0, [sp, #296]
	bl	imp_objc_enumerationMutation
Lc12bc:
	ldr	x8, [sp, #584]
	ldr	x25, [x8, x20, lsl #3]
	ldr	x8, [sp, #280]
	cbz	x8, Lc134c
	mov	x0, x25
	mov	x1, x22
	adrp	x2, #3346432  // str "h"
	add	x2, x2, #864
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, Lc1344
	mov	x0, x25
	mov	x1, x22
	adrp	x2, #3346432  // str "h"
	add	x2, x2, #864
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x8, [sp, #280]
	cmp	x27, x8
	b.le	Lc134c
	b	Lc1384
Lc1344:
	mov	x0, x28
	bl	imp_objc_release
Lc134c:
	mov	x0, x25
	mov	x1, x22
	adrp	x2, #3346432  // str "r"
	add	x2, x2, #800
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [sp, #304]
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
Lc1384:
	add	x20, x20, #1
	cmp	x21, x20
	b.ne	Lc12a4
	add	x2, sp, #576
	add	x3, sp, #1248
	ldr	x0, [sp, #296]
	ldr	x1, [sp, #312]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lc1280
Lc13ac:
	ldr	x0, [sp, #296]
	bl	imp_objc_release
	adrp	x8, #3547136
	ldr	x2, [x8, #504]  // sel compare:
	adrp	x8, #3555328
	ldr	x1, [x8, #2632]  // sel sortUsingSelector:
	ldr	x19, [sp, #304]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3543040
	ldr	x20, [x8, #3520]  // sel count
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x26, #3547136
	cbz	x0, Lc1430
	ldr	x0, [sp, #304]
	mov	x1, x20
	bl	imp_objc_msgSend
	lsr	x2, x0, #1
	adrp	x8, #3543040
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	ldr	x0, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x26, #648]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	b	Lc1434
Lc1430:
	fmov	d8, xzr
Lc1434:
	adrp	x8, #3190784
	ldr	x8, [x8, #760]
	str	x8, [sp, #512]
	adrp	x8, #1699840
	ldr	d0, [x8, #1776]
	str	d0, [sp, #520]
	adr	x8, #1824
	nop
	adrp	x9, #3264512
	add	x9, x9, #48
	str	x8, [sp, #528]
	str	x9, [sp, #536]
	ldr	x8, [sp, #280]
	str	x8, [sp, #544]
	ldr	x8, [sp, #80]
	str	x8, [sp, #552]
	ldr	x8, [sp, #72]
	str	x8, [sp, #560]
	str	d8, [sp, #568]
	adrp	x8, #3547136
	ldr	x1, [x8, #560]  // sel sortUsingComparator:
	add	x2, sp, #512
	ldr	x0, [sp, #296]
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #480]
	stp	q0, q0, [sp, #448]
	ldr	x0, [sp, #296]
	bl	imp_objc_retain
	add	x2, sp, #448
	add	x3, sp, #1120
	str	x0, [sp, #296]
	ldr	x1, [sp, #312]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc1568
	ldr	x8, [sp, #464]
	ldr	x24, [x8]
	adrp	x21, #3346432  // str "u"
	add	x21, x21, #832
Lc14d4:
	mov	x25, #0
	adrp	x8, #3547136
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #3543040
	ldr	x23, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
Lc14f0:
	ldr	x8, [sp, #464]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Lc1508
	ldr	x0, [sp, #296]
	bl	imp_objc_enumerationMutation
Lc1508:
	ldr	x8, [sp, #456]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #272]
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x27, x25
	b.ne	Lc14f0
	add	x2, sp, #448
	add	x3, sp, #1120
	ldr	x0, [sp, #296]
	ldr	x1, [sp, #312]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lc14d4
Lc1568:
	ldr	x19, [sp, #296]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, Lc1694
	adrp	x8, #3543040
	ldr	x1, [x8, #3560]  // sel firstObject
	ldr	x0, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3567616
	ldr	x21, [x8, #2560]
	adrp	x8, #3547136
	ldr	x25, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3346432  // str "h"
	add	x2, x2, #864
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3543040
	ldr	x19, [x8, #2824]  // sel integerValue
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x2, #3346432  // str "f"
	add	x2, x2, #896
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x28, x0
	adrp	x2, #3346432  // str "r"
	add	x2, x2, #800
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x26, #648]
	bl	imp_objc_msgSend
	adrp	x8, #1699840
	ldr	d1, [x8, #2344]
	adrp	x8, #3543040
	ldr	x1, [x8, #2712]  // sel log:
	fdiv	d0, d0, d1
	ldr	x9, [sp, #72]
	ldr	x8, [sp, #80]
	stp	x8, x9, [sp, #32]
	ldr	x8, [sp, #56]
	str	x8, [sp, #24]
	str	d0, [sp, #16]
	stp	x23, x28, [sp]
	adrp	x2, #3346432  // str "download: picked %ldp %ld fps %.0f kbps (res %ld fps %ld rate %ld)"
	add	x2, x2, #928
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
Lc1694:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #384]
	adrp	x8, #3555328
	ldr	x1, [x8, #2592]  // sel downloadNoWatermarkURL
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Lc16cc
	mov	w20, #0
	mov	x22, x21
	b	Lc16f0
Lc16cc:
	adrp	x8, #3567616
	ldr	x0, [x8, #3320]
	adrp	x8, #3547136
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w20, #1
Lc16f0:
	str	x22, [sp, #968]
	adrp	x8, #3555328
	ldr	x1, [x8, #2600]  // sel h264URL
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, Lc1720
	mov	w26, #0
	mov	x24, x23
	b	Lc1744
Lc1720:
	adrp	x8, #3567616
	ldr	x0, [x8, #3320]
	adrp	x8, #3547136
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w26, #1
Lc1744:
	str	x24, [sp, #976]
	adrp	x8, #3555328
	ldr	x1, [x8, #2608]  // sel playURL
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, Lc1774
	mov	w27, #0
	mov	x19, x25
	b	Lc1798
Lc1774:
	adrp	x8, #3567616
	ldr	x0, [x8, #3320]
	adrp	x8, #3547136
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w27, #1
Lc1798:
	str	x19, [sp, #984]
	adrp	x8, #3567616
	ldr	x0, [x8, #2592]
	adrp	x8, #3543040
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #968
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	cbz	w27, Lc17d0
	mov	x0, x19
	bl	imp_objc_release
Lc17d0:
	mov	x0, x25
	bl	imp_objc_release
	cbz	w26, Lc17e4
	mov	x0, x24
	bl	imp_objc_release
Lc17e4:
	mov	x0, x23
	bl	imp_objc_release
	cbz	w20, Lc17f8
	mov	x0, x22
	bl	imp_objc_release
Lc17f8:
	mov	x0, x21
	bl	imp_objc_release
	add	x2, sp, #384
	add	x3, sp, #992
	ldr	x0, [sp, #288]
	ldr	x1, [sp, #312]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc19a8
	ldr	x8, [sp, #400]
	ldr	x23, [x8]
	adrp	x25, #3567616
	adrp	x21, #3346432  // str "http"
	add	x21, x21, #640
Lc1830:
	mov	x20, #0
	adrp	x8, #3543040
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	adrp	x8, #3555328
	ldr	x8, [x8, #2616]  // sel URLList
	str	x8, [sp, #280]
	adrp	x8, #3543040
	ldr	x8, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
	stp	x24, x22, [sp, #256]
	stp	x8, x26, [sp, #240]
Lc1868:
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Lc1880
	ldr	x0, [sp, #288]
	bl	imp_objc_enumerationMutation
Lc1880:
	ldr	x8, [sp, #392]
	ldr	x19, [x8, x20, lsl #3]
	ldr	x0, [x25, #3320]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lc1980
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	mov	x0, x19
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	add	x2, sp, #320
	add	x3, sp, #840
	ldr	x1, [sp, #312]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc1970
	ldr	x8, [sp, #336]
	ldr	x24, [x8]
Lc18ec:
	mov	x27, #0
	adrp	x8, #3547136
	ldr	x19, [x8, #520]  // sel hasPrefix:
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
Lc1900:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Lc1918
	mov	x0, x28
	bl	imp_objc_enumerationMutation
Lc1918:
	ldr	x8, [sp, #328]
	ldr	x26, [x8, x27, lsl #3]
	mov	x0, x26
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	cbnz	w0, Lc1960
	add	x27, x27, #1
	cmp	x22, x27
	b.ne	Lc1900
	add	x2, sp, #320
	add	x3, sp, #840
	mov	x0, x28
	ldr	x1, [sp, #312]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lc18ec
	b	Lc1970
Lc1960:
	ldr	x0, [sp, #272]
	ldr	x1, [sp, #240]
	mov	x2, x26
	bl	imp_objc_msgSend
Lc1970:
	mov	x0, x28
	bl	imp_objc_release
	ldp	x24, x22, [sp, #256]
	ldr	x26, [sp, #248]
Lc1980:
	add	x20, x20, #1
	cmp	x20, x26
	b.ne	Lc1868
	add	x2, sp, #384
	add	x3, sp, #992
	ldr	x0, [sp, #288]
	ldr	x1, [sp, #312]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lc1830
Lc19a8:
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x0, [sp, #304]
	bl	imp_objc_release
	ldr	x0, [sp, #296]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
Lc19c8:
	ldr	x20, [sp, #272]
	mov	x0, x20
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3190784
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc1a34
	mov	x0, x19
	add	sp, sp, #1840
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	imp_objc_autoreleaseReturnValue
Lc1a34:
	bl	imp___stack_chk_fail
	b	Lc1aa0
	b	Lc1aa0
	b	Lc1aa0
	b	Lc1aa0
	b	Lc1aa0
	b	Lc1ab0
	b	Lc1ab0
	b	Lc1aa0
	b	Lc1aa0
	b	Lc1aa0
	b	Lc1ab0
	b	Lc1aa0
	b	Lc1aa0
	b	Lc1aa0
	b	Lc1aa0
	b	Lc1ab0
	b	Lc1ab0
	b	Lc1ab0
	b	Lc1aa0
	b	Lc1ab0
	b	Lc1aa0
	b	Lc1aa0
	b	Lc1ab0
	b	Lc1ab0
	b	Lc1ab0
	b	Lc1aa0
Lc1aa0:
	mov	x8, x1
	mov	x19, x0
	b	Lc1adc
	b	Lc1ab0
Lc1ab0:
	mov	x8, x1
	mov	x19, x0
	cmp	w8, #1
	b.ne	Lc1adc
	mov	x0, x19
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	Lc1224
Lc1adc:
	cmp	w8, #1
	b.ne	Lc1b60
	mov	x0, x19
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3567616
	ldr	x20, [x8, #2560]
	adrp	x8, #3547136
	ldr	x1, [x8, #576]  // sel reason
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3543040
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3346432  // str "resolve urls failed: %@"
	add	x2, x2, #960
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	bl	imp_objc_end_catch
	adrp	x8, #3543040
	ldr	x8, [x8, #3920]  // sel array
	str	x8, [sp, #96]
	b	Lc19c8
	mov	x19, x0
	bl	imp_objc_end_catch
Lc1b60:
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function c1f7c CLDDownloader -downloadVideoFromAweme: v24@0:8@16
CLDDownloader_downloadVideoFromAweme__c1f7c:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3555328
	ldr	x1, [x8, #2640]  // sel busy
	mov	x0, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lc21e8
	adrp	x25, #3567616
	ldr	x0, [x25, #3416]
	adrp	x8, #3555328
	ldr	x1, [x8, #2648]  // sel videoURLCandidatesForAweme:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3547136
	ldr	x23, [x8, #680]  // sel mutableCopy
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3543040
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, Lc2024
	mov	x0, x24
	bl	imp_objc_retain
	b	Lc2040
Lc2024:
	ldr	x0, [x25, #3416]
	adrp	x8, #3551232
	ldr	x1, [x8, #2656]  // sel noWatermarkURLForAweme:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
Lc2040:
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x22, Lc20e8
	adrp	x8, #3538944
	ldr	x24, [x8, #3520]  // sel count
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, Lc207c
	adrp	x8, #3543040
	ldr	x1, [x8, #1032]  // sel removeObjectAtIndex:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
Lc207c:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ls	Lc2138
	adrp	x8, #3543040
	ldr	x1, [x8, #872]  // sel subarrayWithRange:
	mov	x0, x20
	mov	x2, #0
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2664]  // sel setVideoFallbacks:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	b	Lc214c
Lc20e8:
	adrp	x8, #3563520
	ldr	x0, [x8, #3872]
	adrp	x8, #3551232
	ldr	x1, [x8, #1456]  // sel showInKeyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3342336  // str "\u041d\u0435\u0442 \u0441\u0441\u044b\u043b\u043a\u0438 \u043d\u0430 \u0432\u0438\u0434\u0435\u043e"
	add	x0, x0, #992
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	b	Lc21c8
Lc2138:
	adrp	x8, #3551232
	ldr	x1, [x8, #2664]  // sel setVideoFallbacks:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
Lc214c:
	adrp	x8, #3551232
	ldr	x1, [x8, #2672]  // sel setAudioFileName:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x25, #3416]
	adrp	x8, #3551232
	ldr	x1, [x8, #2680]  // sel expectedSizeForAweme:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x0, #3313664  // str "\u0412\u0438\u0434\u0435\u043e"
	add	x0, x0, #2304
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3313664  // str "\u0431\u0435\u0437 \u0432\u043e\u0434\u044f\u043d\u043e\u0433\u043e \u0437\u043d\u0430\u043a\u0430"
	add	x0, x0, #3488
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2688]  // sel startURL:expected:title:subtitle:
	mov	x0, x21
	mov	x2, x22
	mov	x3, x25
	mov	x4, x23
	mov	x5, x24
	bl	imp_objc_msgSend
Lc21c8:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
Lc21e8:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function c2204 CLDDownloader -downloadAudioFromAweme: v24@0:8@16
CLDDownloader_downloadAudioFromAweme__c2204:
	sub	sp, sp, #384
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	mov	x20, x0
	adrp	x8, #3186688
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2640]  // sel busy
	mov	x0, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lc2790
	adrp	x8, #3551232
	ldr	x1, [x8, #2696]  // sel music
	mov	x22, #0
	mov	x21, #0
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	adrp	x8, #3551232
	ldr	x23, [x8, #2608]  // sel playURL
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2616]  // sel URLList
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3538944
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #144
	mov	x0, x22
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc2398
	stp	x23, x20, [sp, #24]
	str	x19, [sp, #40]
	ldr	x8, [sp, #64]
	ldr	x28, [x8]
	adrp	x8, #3543040
	adrp	x25, #3342336  // str "http"
	add	x25, x25, #640
Lc2304:
	mov	x20, #0
	mov	x23, x8
	ldr	x26, [x8, #520]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
Lc2318:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	Lc2330
	mov	x0, x22
	bl	imp_objc_enumerationMutation
Lc2330:
	ldr	x8, [sp, #56]
	ldr	x27, [x8, x20, lsl #3]
	mov	x0, x27
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	cbnz	w0, Lc2380
	add	x20, x20, #1
	cmp	x19, x20
	b.ne	Lc2318
	add	x2, sp, #48
	add	x3, sp, #144
	mov	x0, x22
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x8, x23
	cbnz	x0, Lc2304
	mov	x21, #0
	b	Lc238c
Lc2380:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x21, x0
Lc238c:
	ldp	x20, x19, [sp, #32]
	ldr	x23, [sp, #24]
	b	Lc239c
Lc2398:
	mov	x21, #0
Lc239c:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3551232
	ldr	x1, [x8, #2704]  // sel musicName
	mov	x22, #0
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2624]  // sel remoteFileSize
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	x21, Lc2744
Lc2400:
	adrp	x8, #3563520
	ldr	x0, [x8, #2792]
	adrp	x8, #3538944
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3547136
	ldr	x1, [x8, #2504]  // sel pathExtension
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3543040
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3342336  // str "mp3"
	add	x8, x8, #1088
	adrp	x9, #3342336  // str "m4a"
	add	x9, x9, #1120
	stp	x8, x9, [sp, #112]
	adrp	x8, #3342336  // str "aac"
	add	x8, x8, #1152
	adrp	x9, #3342336  // str "wav"
	add	x9, x9, #1184
	stp	x8, x9, [sp, #128]
	adrp	x8, #3563520
	ldr	x0, [x8, #2592]
	adrp	x8, #3538944
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #112
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3538944
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	tbnz	w26, #0, Lc24e4
	mov	x0, x24
	bl	imp_objc_release
	adrp	x24, #3342336  // str "m4a"
	add	x24, x24, #1120
Lc24e4:
	adrp	x8, #3563520
	ldr	x0, [x8, #2736]
	adrp	x8, #3547136
	ldr	x1, [x8, #176]  // sel characterSetWithCharactersInString:
	adrp	x2, #3342336  // str "/\\:?%*|\"<>\n\r"
	add	x2, x2, #1216
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3538944
	ldr	x27, [x8, #2944]  // sel length
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #3342336  // str "TikTok sound"
	add	x8, x8, #1248
	cmp	x0, #0
	csel	x0, x8, x22, eq
	adrp	x8, #3538944
	ldr	x1, [x8, #3896]  // sel componentsSeparatedByCharactersInSet:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3538944
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #3342336  // str " "
	add	x2, x2, #1280
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, #61
	b.lo	Lc25b4
	adrp	x8, #3543040
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x26
	mov	w2, #60
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x26, x28
Lc25b4:
	adrp	x8, #3563520
	ldr	x0, [x8, #2632]
	adrp	x8, #3543040
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x26, x24, [sp]
	adrp	x2, #3342336  // str "%@.%@"
	add	x2, x2, #1312
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2672]  // sel setAudioFileName:
	mov	x0, x20
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	adrp	x0, #3342336  // str "\u0410\u0443\u0434\u0438\u043e"
	add	x0, x0, #1344
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, Lc2648
	adrp	x8, #3551232
	ldr	x1, [x8, #2688]  // sel startURL:expected:title:subtitle:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x23
	mov	x4, x28
	mov	x5, x22
	bl	imp_objc_msgSend
	b	Lc2688
Lc2648:
	adrp	x0, #3313664  // str "\u0437\u0432\u0443\u043a \u0438\u0437 \u0432\u0438\u0434\u0435\u043e"
	add	x0, x0, #3552
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2688]  // sel startURL:expected:title:subtitle:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x23
	mov	x4, x28
	mov	x5, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
Lc2688:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	b	Lc277c
	b	Lc26c0
	stp	x20, x19, [sp, #32]
	b	Lc26c0
	stp	x20, x19, [sp, #32]
	mov	x23, x0
	b	Lc26cc
Lc26c0:
	mov	x23, x0
	mov	x22, #0
	mov	x21, #0
Lc26cc:
	cmp	w1, #1
	b.ne	Lc27dc
	mov	x0, x23
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3563520
	ldr	x24, [x8, #2560]
	adrp	x8, #3543040
	ldr	x1, [x8, #576]  // sel reason
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3538944
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3342336  // str "resolve audio failed: %@"
	add	x2, x2, #1024
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	bl	imp_objc_end_catch
	mov	x23, #0
	ldp	x20, x19, [sp, #32]
	cbnz	x21, Lc2400
Lc2744:
	adrp	x8, #3563520
	ldr	x0, [x8, #3872]
	adrp	x8, #3551232
	ldr	x1, [x8, #1456]  // sel showInKeyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	adrp	x2, #3342336  // str "\u041d\u0435\u0442 \u0441\u0441\u044b\u043b\u043a\u0438 \u043d\u0430 \u0437\u0432\u0443\u043a"
	add	x2, x2, #1056
	bl	imp_objc_msgSend
	mov	x0, x20
Lc277c:
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
Lc2790:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3186688
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc27d0
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	add	sp, sp, #384
	ret
Lc27d0:
	bl	imp___stack_chk_fail
	mov	x23, x0
	bl	imp_objc_end_catch
Lc27dc:
	mov	x0, x23
	bl	imp__Unwind_Resume
	brk	#0x1

// @function c27e8 CLDDownloader -startURL:expected:title:subtitle: v48@0:8@16q24@32@40
CLDDownloader_startURL_expected_title_subtitle__c27e8:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x5
	mov	x23, x3
	mov	x21, x2
	mov	x22, x0
	adrp	x8, #3186688
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	mov	x0, x4
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3563520
	ldr	x0, [x8, #2792]
	adrp	x8, #3538944
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Lc2aa0
	adrp	x8, #3551232
	ldr	x1, [x8, #2712]  // sel setBusy:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3551232
	ldr	x1, [x8, #2720]  // sel setExpectedBytes:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #3563520
	ldr	x0, [x8, #3872]
	adrp	x8, #3551232
	ldr	x1, [x8, #1456]  // sel showInKeyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2728]  // sel setHud:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3551232
	ldr	x1, [x8, #2736]  // sel hud
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2168]  // sel setTitle:subtitle:
	mov	x2, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3551232
	ldr	x23, [x8, #2744]  // sel session
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cbnz	x24, Lc2a08
	adrp	x8, #3563520
	ldr	x0, [x8, #3960]
	adrp	x8, #3551232
	ldr	x1, [x8, #2752]  // sel defaultSessionConfiguration
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3342336  // str "User-Agent"
	add	x8, x8, #1408
	adrp	x9, #3342336  // str "com.ss.iphone.ugc.Ame/TikTok"
	add	x9, x9, #1440
	adrp	x10, #3342336  // str "Referer"
	add	x10, x10, #1472
	stp	x8, x10, [sp, #8]
	adrp	x8, #3342336  // str "https://www.tiktok.com/"
	add	x8, x8, #1504
	stp	x9, x8, [sp, #24]
	adrp	x8, #3563520
	ldr	x0, [x8, #2584]
	adrp	x8, #3538944
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2760]  // sel setHTTPAdditionalHeaders:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3563520
	ldr	x0, [x8, #2800]
	adrp	x8, #3551232
	ldr	x1, [x8, #2768]  // sel sessionWithConfiguration:delegate:delegateQueue:
	mov	x2, x24
	mov	x3, x22
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2776]  // sel setSession:
	mov	x0, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
Lc2a08:
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2784]  // sel downloadTaskWithURL:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3538944
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3563520
	ldr	x22, [x8, #2560]
	adrp	x8, #3551232
	ldr	x1, [x8, #2352]  // sel host
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3538944
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3342336  // str "download started: %@"
	add	x2, x2, #1536
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	b	Lc2af8
Lc2aa0:
	adrp	x8, #3563520
	ldr	x0, [x8, #3872]
	adrp	x8, #3551232
	ldr	x1, [x8, #1456]  // sel showInKeyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3342336  // str "\u041d\u0435\u043a\u043e\u0440\u0440\u0435\u043a\u0442\u043d\u0430\u044f \u0441\u0441\u044b\u043b\u043a\u0430"
	add	x0, x0, #1376
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
Lc2af8:
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #3186688
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc2b48
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret
Lc2b48:
	bl	imp___stack_chk_fail

// @function c2b4c CLDDownloader -finishBusy v16@0:8
CLDDownloader_finishBusy_c2b4c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2712]  // sel setBusy:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3551232
	ldr	x1, [x8, #2728]  // sel setHud:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3551232
	ldr	x1, [x8, #2664]  // sel setVideoFallbacks:
	mov	x0, x19
	mov	x2, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function c2b9c CLDDownloader +photoURLsForAweme: @24@0:8@16
CLDDownloader_class_photoURLsForAweme__c2b9c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #992
	mov	x0, x2
	adrp	x8, #3186688
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x25, #3563520
	ldr	x0, [x25, #2784]
	adrp	x8, #3538944
	ldr	x27, [x8, #3920]  // sel array
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3543040
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3342336  // str "photoAlbum"
	add	x2, x2, #1568
	str	x19, [sp, #72]
	mov	x0, x19
	stp	x21, x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #3342336  // str "photos"
	add	x2, x2, #1600
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3563520
	ldr	x0, [x8, #2592]
	adrp	x8, #3538944
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3538944
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, Lc32fc
	movi	v0.16b, #0
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #368]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #3538944
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #368
	sub	x3, x29, #224
	str	x0, [sp, #56]
	str	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x19, [sp, #120]
	cbz	x0, Lc32e4
	adrp	x9, #3538944
	adrp	x22, #3538944
	ldr	x8, [sp, #384]
	adrp	x10, #3538944
	ldr	x8, [x8]
	str	x8, [sp, #40]
	str	x27, [sp, #96]
Lc2cd8:
	mov	x20, #0
	ldr	x8, [x9, #2768]
	str	x8, [sp, #48]
	ldr	x9, [x22, #3520]
	ldr	x8, [x10, #3936]
	str	x8, [sp, #16]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x8, x9, [sp, #24]
Lc2cfc:
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	ldr	x9, [sp, #40]
	cmp	x8, x9
	b.eq	Lc2d18
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
Lc2d18:
	ldr	x8, [sp, #376]
	str	x20, [sp, #64]
	ldr	x20, [x8, x20, lsl #3]
	ldr	x0, [x25, #2784]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	ldr	x0, [x25, #2784]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #336]
	adrp	x8, #3342336  // str "originPhotoURL"
	add	x8, x8, #1632
	str	x8, [sp, #696]
	adrp	x8, #3342336  // str "photoRankedURLModels"
	add	x8, x8, #1664
	str	x8, [sp, #704]
	adrp	x8, #3342336  // str "thumbnailPhotoURL"
	add	x8, x8, #1696
	str	x8, [sp, #712]
	adrp	x8, #3563520
	ldr	x0, [x8, #2592]
	add	x2, sp, #696
	ldr	x1, [sp, #48]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #304
	add	x3, sp, #720
	mov	x25, x0
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc2f54
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	str	x8, [sp, #144]
Lc2dcc:
	mov	x21, #0
	adrp	x8, #3538944
	ldr	x8, [x8, #2832]  // sel respondsToSelector:
	str	x8, [sp, #152]
	adrp	x8, #3538944
	ldr	x9, [x8, #3936]  // sel addObject:
	ldr	x8, [x22, #3520]
	str	x8, [sp, #128]
	adrp	x8, #3543040
	ldr	x8, [x8, #872]  // sel subarrayWithRange:
	str	x8, [sp, #104]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
	adrp	x8, #3543040
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	stp	x9, x8, [sp, #80]
Lc2e0c:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	ldr	x9, [sp, #144]
	cmp	x8, x9
	b.eq	Lc2e28
	mov	x0, x25
	bl	imp_objc_enumerationMutation
Lc2e28:
	ldr	x8, [sp, #312]
	ldr	x22, [x8, x21, lsl #3]
	mov	x0, x22
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	tbz	w0, #0, Lc2edc
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lc2e68:
	adrp	x8, #3563520
	ldr	x0, [x8, #2592]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Lc2ee4
	mov	x0, x22
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	cmp	x0, #4
	mov	w8, #4
	csel	x3, x0, x8, lo
	mov	x0, x22
	ldr	x1, [sp, #104]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [sp, #136]
	ldr	x1, [sp, #88]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	b	Lc2ef8
Lc2edc:
	mov	x22, #0
	b	Lc2ef8
Lc2ee4:
	cbz	x22, Lc2ef8
	ldr	x0, [sp, #136]
	ldr	x1, [sp, #80]
	mov	x2, x22
	bl	imp_objc_msgSend
Lc2ef8:
	mov	x0, x22
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x28, x21
	b.ne	Lc2e0c
	b	Lc2f34
	mov	x8, x1
	mov	x22, x0
	cmp	w8, #1
	b.ne	Lc3354
	mov	x0, x22
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x22, #0
	b	Lc2e68
Lc2f34:
	add	x2, sp, #304
	add	x3, sp, #720
	mov	x0, x25
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x22, #3538944
	cbnz	x0, Lc2dcc
Lc2f54:
	mov	x0, x25
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #240]
	ldr	x0, [sp, #136]
	bl	imp_objc_retain
	add	x2, sp, #240
	add	x3, sp, #568
	str	x0, [sp, #88]
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x21, [sp, #112]
	adrp	x25, #3563520
	cbz	x0, Lc3274
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	str	x8, [sp, #104]
Lc2fa0:
	mov	x26, #0
	adrp	x8, #3538944
	ldr	x9, [x8, #2832]  // sel respondsToSelector:
	ldr	x8, [x22, #3520]
	str	x8, [sp, #80]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x8, x9, [sp, #128]
Lc2fc0:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	ldr	x9, [sp, #104]
	cmp	x8, x9
	b.eq	Lc2fdc
	ldr	x0, [sp, #88]
	bl	imp_objc_enumerationMutation
Lc2fdc:
	ldr	x8, [sp, #248]
	ldr	x22, [x8, x26, lsl #3]
	mov	x21, #0
	adrp	x0, #3342336  // str "originURLList"
	add	x0, x0, #1728
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x21, #0
	mov	x0, x22
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	cbz	w0, Lc3034
	mov	x21, #0
	mov	x0, x22
	mov	x1, x19
	adrp	x2, #3338240  // str "originURLList"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	Lc3038
Lc3034:
	mov	x21, #0
Lc3038:
	adrp	x8, #3559424
	ldr	x0, [x8, #2592]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Lc306c
	mov	x0, x21
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	cbnz	x0, Lc30c8
Lc306c:
	adrp	x0, #3338240  // str "URLList"
	add	x0, x0, #608
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	cbz	w0, Lc30bc
	mov	x0, x22
	mov	x1, x19
	adrp	x2, #3338240  // str "URLList"
	add	x2, x2, #608
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x20
	b	Lc30c8
Lc30bc:
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, #0
Lc30c8:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
	adrp	x8, #3559424
	ldr	x0, [x8, #2592]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3182592
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x21, x8, ne
	bl	imp_objc_retain
	mov	x22, x0
	add	x2, sp, #176
	add	x3, sp, #440
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	stp	x21, x26, [sp, #144]
	cbz	x0, Lc3200
	ldr	x8, [sp, #192]
	ldr	x25, [x8]
Lc3134:
	mov	x19, #0
	adrp	x8, #3538944
	ldr	x20, [x8, #520]  // sel hasPrefix:
	adrp	x8, #3534848
	ldr	x28, [x8, #3928]  // sel containsObject:
	nop
	ldr	x21, [x8, #3936]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
Lc3158:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	Lc3170
	mov	x0, x22
	bl	imp_objc_enumerationMutation
Lc3170:
	ldr	x8, [sp, #184]
	ldr	x26, [x8, x19, lsl #3]
	adrp	x8, #3559424
	ldr	x0, [x8, #2632]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Lc31d8
	mov	x0, x26
	mov	x1, x20
	adrp	x2, #3338240  // str "http"
	add	x2, x2, #640
	bl	imp_objc_msgSend
	cbz	w0, Lc31d8
	ldr	x0, [sp, #168]
	mov	x1, x28
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lc31d8
	ldr	x0, [sp, #168]
	mov	x1, x21
	mov	x2, x26
	bl	imp_objc_msgSend
Lc31d8:
	add	x19, x19, #1
	cmp	x27, x19
	b.ne	Lc3158
	add	x2, sp, #176
	add	x3, sp, #440
	mov	x0, x22
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lc3134
Lc3200:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x26, [sp, #152]
	add	x26, x26, #1
	ldp	x19, x8, [sp, #120]
	cmp	x26, x8
	ldr	x21, [sp, #112]
	adrp	x25, #3559424
	ldr	x27, [sp, #96]
	adrp	x22, #3534848
	b.ne	Lc2fc0
	b	Lc3258
	mov	x8, x1
	mov	x22, x0
	cmp	w8, #1
	b.ne	Lc3354
	mov	x0, x22
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lc30c8
Lc3258:
	add	x2, sp, #240
	add	x3, sp, #568
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lc2fa0
Lc3274:
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	cbz	x0, Lc329c
	mov	x0, x21
	ldr	x1, [sp, #16]
	ldr	x2, [sp, #168]
	bl	imp_objc_msgSend
Lc329c:
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x20, [sp, #64]
	add	x20, x20, #1
	ldr	x8, [sp, #24]
	cmp	x20, x8
	b.ne	Lc2cfc
	add	x2, sp, #368
	sub	x3, x29, #224
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #3534848
	adrp	x10, #3534848
	cbnz	x0, Lc2cd8
Lc32e4:
	ldr	x19, [sp, #56]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	b	Lc33c4
Lc32fc:
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, #0
	b	Lc33e4
	b	Lc334c
	b	Lc334c
	b	Lc334c
	b	Lc334c
	b	Lc334c
	b	Lc334c
	b	Lc334c
	b	Lc334c
	b	Lc334c
	b	Lc334c
	b	Lc334c
	b	Lc334c
	b	Lc334c
	b	Lc334c
	b	Lc334c
	b	Lc334c
Lc334c:
	mov	x8, x1
	mov	x22, x0
Lc3354:
	cmp	w8, #1
	b.ne	Lc3440
	mov	x0, x22
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3559424
	ldr	x20, [x8, #2560]
	adrp	x8, #3538944
	ldr	x1, [x8, #576]  // sel reason
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3534848
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3338240  // str "photo urls failed: %@"
	add	x2, x2, #1760
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldr	x21, [sp, #112]
Lc33c4:
	adrp	x8, #3534848
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x21, eq
	bl	imp_objc_retain
	mov	x19, x0
Lc33e4:
	ldr	x20, [sp, #72]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3182592
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc3434
	mov	x0, x19
	add	sp, sp, #992
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
Lc3434:
	bl	imp___stack_chk_fail
	mov	x22, x0
	bl	imp_objc_end_catch
Lc3440:
	mov	x0, x22
	bl	imp__Unwind_Resume
	brk	#0x1

// @function c344c CLDDownloader -downloadPhotos: v24@0:8@16
CLDDownloader_downloadPhotos__c344c:
	sub	sp, sp, #192
	stp	d9, d8, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3547136
	ldr	x1, [x8, #2640]  // sel busy
	mov	x0, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lc366c
	adrp	x8, #3534848
	ldr	x21, [x8, #3520]  // sel count
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, Lc366c
	adrp	x8, #3547136
	ldr	x1, [x8, #2712]  // sel setBusy:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3559424
	ldr	x0, [x8, #3872]
	adrp	x8, #3547136
	ldr	x1, [x8, #1456]  // sel showInKeyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3547136
	ldr	x1, [x8, #2728]  // sel setHud:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	Lc3524
	adrp	x0, #3338240  // str "\u0424\u043e\u0442\u043e"
	add	x0, x0, #1792
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	Lc357c
Lc3524:
	adrp	x8, #3559424
	ldr	x22, [x8, #2632]
	adrp	x0, #3338240  // str "\u0424\u043e\u0442\u043e \u00b7 %lu \u0448\u0442."
	add	x0, x0, #1824
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3538944
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
Lc357c:
	adrp	x8, #3547136
	ldr	x1, [x8, #2736]  // sel hud
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3309568  // str "\u0431\u0435\u0437 \u0432\u043e\u0434\u044f\u043d\u043e\u0433\u043e \u0437\u043d\u0430\u043a\u0430"
	add	x0, x0, #3488
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3547136
	ldr	x1, [x8, #2168]  // sel setTitle:subtitle:
	mov	x0, x22
	mov	x2, x21
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x22, #3182592
	ldr	x22, [x22, #768]
	str	x22, [sp, #64]
	adrp	x8, #1691648
	ldr	d8, [x8, #1600]
	adr	x8, #164
	nop
	str	d8, [sp, #72]
	adrp	x9, #3182592
	add	x9, x9, #2944
	stp	x8, x9, [sp, #80]
	str	x20, [sp, #96]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #104]
	adrp	x8, #3559424
	ldr	x0, [x8, #3968]
	str	x22, [sp, #16]
	str	d8, [sp, #24]
	adr	x8, #136
	nop
	adrp	x9, #3256320
	add	x9, x9, #80
	stp	x8, x9, [sp, #32]
	add	x8, sp, #64
	stp	x8, x20, [sp, #48]
	adrp	x8, #3547136
	ldr	x1, [x8, #2808]  // sel requestAuthorizationForAccessLevel:handler:
	add	x3, sp, #16
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
Lc366c:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	d9, d8, [sp, #112]
	add	sp, sp, #192
	ret

// @function c37d4 CLDDownloader -fetchPhoto:of:saved: v40@0:8Q16@24Q32
CLDDownloader_fetchPhoto_of_saved__c37d4:
	sub	sp, sp, #176
	stp	d9, d8, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x21, x4
	mov	x22, x2
	mov	x20, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3534848
	ldr	x23, [x8, #3520]  // sel count
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #3547136
	ldr	x1, [x8, #2736]  // sel hud
	cmp	x0, x22
	b.ls	Lc3904
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ucvtf	d8, x22
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	ucvtf	d0, x0
	fdiv	d0, d8, d0
	adrp	x8, #3547136
	ldr	x1, [x8, #2816]  // sel setProgress:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3534848
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3182592
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	adrp	x8, #1691648
	ldr	d0, [x8, #1600]
	str	d0, [sp, #24]
	adr	x8, #368
	nop
	adrp	x9, #3256320
	add	x9, x9, #368
	stp	x8, x9, [sp, #32]
	str	x20, [sp, #48]
	str	x22, [sp, #64]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #56]
	str	x21, [sp, #72]
	adrp	x8, #3547136
	ldr	x1, [x8, #2856]  // sel fetchURLs:index:done:
	add	x4, sp, #16
	mov	x0, x20
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	b	Lc39f0
Lc3904:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x21, Lc39a4
	adrp	x0, #3280896  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3559424
	ldr	x24, [x8, #2632]
	adrp	x0, #3338240  // str "\u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e \u0432 \u00ab\u0424\u043e\u0442\u043e\u00bb: %lu"
	add	x0, x0, #1888
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3538944
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x21, [sp]
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3547136
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x0, x22
	mov	x2, x23
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	b	Lc39d0
Lc39a4:
	adrp	x0, #3338240  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0444\u043e\u0442\u043e"
	add	x0, x0, #1920
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3547136
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
Lc39d0:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3547136
	ldr	x1, [x8, #2800]  // sel finishBusy
	mov	x0, x20
	bl	imp_objc_msgSend
Lc39f0:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #176
	ret

// @function c3de8 CLDDownloader -fetchURLs:index:done: v40@0:8@16Q24@?32
CLDDownloader_fetchURLs_index_done__c3de8:
	sub	sp, sp, #144
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x4
	mov	x22, x3
	mov	x23, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3534848
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, x22
	b.ls	Lc3fb4
	adrp	x8, #3559424
	ldr	x21, [x8, #2792]
	adrp	x8, #3534848
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3534848
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x21, Lc3fc8
	adrp	x8, #3559424
	ldr	x0, [x8, #2952]
	adrp	x8, #3538944
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3538944
	ldr	x25, [x8, #784]  // sel setValue:forHTTPHeaderField:
	adrp	x2, #3338240  // str "com.ss.iphone.ugc.Ame/TikTok"
	add	x2, x2, #1440
	adrp	x3, #3338240  // str "User-Agent"
	add	x3, x3, #1408
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x2, #3338240  // str "https://www.tiktok.com/"
	add	x2, x2, #1504
	adrp	x3, #3338240  // str "Referer"
	add	x3, x3, #1472
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #3559424
	ldr	x0, [x8, #2800]
	adrp	x8, #3534848
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3182592
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1691648
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #236
	nop
	adrp	x9, #3256320
	add	x9, x9, #416
	stp	x8, x9, [sp, #16]
	mov	x0, x20
	bl	imp_objc_retain
	stp	x0, x23, [sp, #32]
	mov	x0, x19
	bl	imp_objc_retain
	stp	x0, x22, [sp, #48]
	adrp	x8, #3538944
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	mov	x3, sp
	mov	x0, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3534848
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	b	Lc3fe4
Lc3fb4:
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	x1, #0
	blr	x8
	b	Lc3fec
Lc3fc8:
	add	x3, x22, #1
	adrp	x8, #3547136
	ldr	x1, [x8, #2856]  // sel fetchURLs:index:done:
	mov	x0, x23
	mov	x2, x19
	mov	x4, x20
	bl	imp_objc_msgSend
Lc3fe4:
	mov	x0, x21
	bl	imp_objc_release
Lc3fec:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	add	sp, sp, #144
	ret

// @function c41d8 CLDDownloader -URLSession:downloadTask:didWriteData:totalBytesWritten:totalBytesExpectedToWrite: v56@0:8@16@24q32q40q48
CLDDownloader_URLSession_downloadTask_didWriteData_totalBytesWritten_totalBytesExpectedToWrite__c41d8:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x23, x6
	mov	x22, x5
	mov	x21, x3
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	cmp	x23, #0
	b.gt	Lc423c
	adrp	x8, #3543040
	ldr	x1, [x8, #2864]  // sel expectedBytes
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	cmp	x0, #1
	b.lt	Lc42b4
Lc423c:
	scvtf	d0, x22
	scvtf	d1, x23
	fdiv	d0, d0, d1
Lc4248:
	adrp	x8, #3178496
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1687552
	ldr	d1, [x8, #1600]
	str	d1, [sp, #8]
	adr	x8, #92
	nop
	adrp	x9, #3178496
	add	x9, x9, #3360
	stp	x8, x9, [sp, #16]
	str	x20, [sp, #32]
	str	d0, [sp, #40]
	adrp	x0, #3178496
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret
Lc42b4:
	fmov	d0, xzr
	b	Lc4248

// @function c4308 CLDDownloader -URLSession:downloadTask:didFinishDownloadingToURL: v40@0:8@16@24@32
CLDDownloader_URLSession_downloadTask_didFinishDownloadingToURL__c4308:
	sub	sp, sp, #240
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x20, x4
	mov	x21, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #3543040
	ldr	x23, [x8, #2872]  // sel response
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3555328
	ldr	x0, [x8, #2808]
	adrp	x8, #3530752
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3530752
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, Lc4438
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3530752
	ldr	x1, [x8, #3960]  // sel statusCode
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #400
	b.lt	Lc4440
	adrp	x8, #3555328
	ldr	x0, [x8, #2560]
	adrp	x8, #3530752
	ldr	x1, [x8, #2712]  // sel log:
	str	x23, [sp]
	adrp	x2, #3334144  // str "download http %ld"
	add	x2, x2, #2016
	bl	imp_objc_msgSend
	adrp	x8, #3178496
	ldr	x8, [x8, #768]
	str	x8, [sp, #96]
	adrp	x8, #1687552
	ldr	d0, [x8, #1600]
	str	d0, [sp, #104]
	adr	x8, #1236
	nop
	adrp	x9, #3178496
	add	x9, x9, #3360
	stp	x8, x9, [sp, #112]
	stp	x21, x23, [sp, #128]
	adrp	x0, #3178496
	ldr	x0, [x0, #808]
	add	x1, sp, #96
	bl	imp_dispatch_async
	b	Lc46f0
Lc4438:
	mov	x0, x22
	bl	imp_objc_release
Lc4440:
	adrp	x8, #3543040
	ldr	x25, [x8, #2880]  // sel audioFileName
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, Lc4474
	mov	x0, x23
	bl	imp_objc_retain
	mov	x22, x0
	b	Lc44d8
Lc4474:
	adrp	x8, #3555328
	ldr	x22, [x8, #2632]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #3534848
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3534848
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	adrp	x8, #3534848
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #3334144  // str "skytok_%.0f.mp4"
	add	x2, x2, #2080
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
Lc44d8:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3555328
	ldr	x23, [x8, #2792]
	bl	imp_NSTemporaryDirectory
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3530752
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3543040
	ldr	x1, [x8, #2184]  // sel fileURLWithPath:
	mov	x0, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x20, #3555328
	ldr	x0, [x20, #2776]
	adrp	x8, #3530752
	ldr	x26, [x8, #3864]  // sel defaultManager
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3534848
	ldr	x27, [x8, #2328]  // sel removeItemAtURL:error:
	mov	x1, x27
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x20, #2776]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	xzr, [sp, #88]
	adrp	x8, #3534848
	ldr	x1, [x8, #2360]  // sel moveItemAtURL:toURL:error:
	add	x4, sp, #88
	ldr	x2, [sp, #40]
	mov	x3, x23
	bl	imp_objc_msgSend
	ldr	x0, [sp, #88]
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x28
	bl	imp_objc_release
	cbz	x24, Lc4618
	adrp	x8, #3178496
	ldr	x8, [x8, #768]
	str	x8, [sp, #48]
	adrp	x8, #1687552
	ldr	d0, [x8, #1600]
	adr	x8, #960
	nop
	str	d0, [sp, #56]
	adrp	x9, #3178496
	add	x9, x9, #2368
	stp	x8, x9, [sp, #64]
	str	x21, [sp, #80]
	adrp	x0, #3178496
	ldr	x0, [x0, #808]
	add	x1, sp, #48
	bl	imp_dispatch_async
	b	Lc46d8
Lc4618:
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	cbz	x25, Lc4650
	adrp	x8, #3543040
	ldr	x1, [x8, #2888]  // sel shareAudioFile:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	b	Lc46d8
Lc4650:
	adrp	x8, #3555328
	ldr	x0, [x8, #3984]
	adrp	x8, #3543040
	ldr	x1, [x8, #2896]  // sel URLAssetWithURL:options:
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3178496
	ldr	x8, [x8, #72]
	ldr	x2, [x8]
	adrp	x8, #3543040
	ldr	x1, [x8, #2904]  // sel tracksWithMediaType:
	str	x0, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3530752
	ldr	x1, [x8, #3520]  // sel count
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	x28, Lc4720
Lc46bc:
	adrp	x8, #3543040
	ldr	x1, [x8, #2920]  // sel saveVideoToPhotos:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
Lc46d0:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
Lc46d8:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
Lc46f0:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	add	sp, sp, #240
	ret
Lc4720:
	adrp	x8, #3543040
	ldr	x1, [x8, #2912]  // sel videoFallbacks
	mov	x0, x21
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x28
	bl	imp_objc_release
	cbz	x25, Lc46bc
	mov	x0, x21
	ldr	x28, [sp, #16]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3530752
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3534848
	ldr	x1, [x8, #1032]  // sel removeObjectAtIndex:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x20, #2776]
	ldr	x20, [sp, #8]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x27
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3555328
	ldr	x25, [x8, #2560]
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #3530752
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3334144  // str "download: the file has no sound \u2014 trying the next quality (%lu left)"
	add	x2, x2, #2144
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3555328
	ldr	x0, [x8, #2792]
	adrp	x8, #3530752
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Lc48d4
	mov	x25, x0
	adrp	x8, #3543040
	ldr	x1, [x8, #2744]  // sel session
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3543040
	ldr	x1, [x8, #2784]  // sel downloadTaskWithURL:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3530752
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	Lc46d0
Lc48d4:
	mov	x0, x20
	bl	imp_objc_release
	b	Lc46bc

// @function c4a30 CLDDownloader -URLSession:task:didCompleteWithError: v40@0:8@16@24@32
CLDDownloader_URLSession_task_didCompleteWithError__c4a30:
	cbz	x4, Lc4ae4
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #3555328
	ldr	x20, [x8, #2560]
	adrp	x8, #3534848
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3530752
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3334144  // str "download failed: %@"
	add	x2, x2, #2176
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3178496
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1687552
	ldr	d0, [x8, #1600]
	adr	x8, #64
	nop
	str	d0, [sp, #16]
	adrp	x9, #3178496
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x0, #3178496
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
Lc4ae4:
	ret

// @function c4b70 CLDDownloader -shareAudioFile: v24@0:8@16
CLDDownloader_shareAudioFile__c4b70:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	mov	x0, x2
	bl	imp_objc_retain
	adrp	x8, #3178496
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1687552
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #80
	nop
	adrp	x9, #3178496
	add	x9, x9, #2944
	stp	x8, x9, [sp, #16]
	stp	x19, x0, [sp, #32]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #3178496
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function c4f68 CLDDownloader -videoDone:didFinishSavingWithError:contextInfo: v40@0:8@16@24^v32
CLDDownloader_videoDone_didFinishSavingWithError_contextInfo__c4f68:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x2
	mov	x20, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3555328
	ldr	x22, [x8, #2776]
	adrp	x8, #3530752
	ldr	x23, [x8, #3864]  // sel defaultManager
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3534848
	ldr	x1, [x8, #440]  // sel removeItemAtPath:error:
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3178496
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1687552
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #92
	nop
	adrp	x9, #3174400
	add	x9, x9, #2944
	stp	x8, x9, [sp, #16]
	stp	x21, x20, [sp, #32]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #3174400
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function c51d8 CLDDownloader -saveVideoToPhotos: v24@0:8@16
CLDDownloader_saveVideoToPhotos__c51d8:
	sub	sp, sp, #224
	stp	d9, d8, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x19, x0
	mov	x0, x2
	bl	imp_objc_retain
	adrp	x21, #3174400
	ldr	x21, [x21, #768]
	stur	x21, [x29, #-96]
	adrp	x8, #1683456
	ldr	d8, [x8, #1600]
	stur	d8, [x29, #-88]
	adr	x8, #228
	nop
	adrp	x9, #3174400
	add	x9, x9, #2944
	stp	x8, x9, [x29, #-80]
	bl	imp_objc_retain
	stp	x0, x19, [x29, #-64]
	str	x21, [sp, #56]
	str	d8, [sp, #64]
	adr	x8, #620
	nop
	adrp	x9, #3174400
	add	x9, x9, #2416
	stp	x8, x9, [sp, #72]
	bl	imp_objc_retain
	stp	x0, x19, [sp, #88]
	sub	x8, x29, #96
	str	x8, [sp, #104]
	adrp	x8, #3551232
	ldr	x20, [x8, #3968]
	str	x21, [sp]
	str	d8, [sp, #8]
	adr	x8, #1080
	nop
	adrp	x9, #3248128
	add	x9, x9, #560
	stp	x8, x9, [sp, #16]
	stp	x19, x0, [sp, #32]
	add	x8, sp, #56
	str	x8, [sp, #48]
	adrp	x8, #3538944
	ldr	x19, [x8, #2808]  // sel requestAuthorizationForAccessLevel:handler:
	bl	imp_objc_retain
	mov	x21, x0
	mov	x3, sp
	mov	x0, x20
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldur	x0, [x29, #-64]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	d9, d8, [sp, #160]
	add	sp, sp, #224
	ret

// @function c57c0 CLDDownloader +topViewController @16@0:8
CLDDownloader_class_topViewController_c57c0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #448
	adrp	x8, #3174400
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	adrp	x8, #3551232
	ldr	x0, [x8, #2992]
	adrp	x8, #3530752
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3530752
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3526656
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	sub	x3, x29, #224
	stp	x19, x1, [sp, #32]
	mov	x0, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc59e0
	ldr	x8, [sp, #128]
	ldr	x22, [x8]
	adrp	x23, #3551232
Lc586c:
	mov	x19, #0
	adrp	x8, #3526656
	ldr	x27, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	adrp	x8, #3530752
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x24, [sp, #16]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
	str	x25, [sp, #8]
Lc5898:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	Lc58b0
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
Lc58b0:
	ldr	x8, [sp, #120]
	ldr	x21, [x8, x19, lsl #3]
	ldr	x0, [x23, #3000]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Lc59bc
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	mov	x0, x21
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #48
	add	x3, sp, #176
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lc5988
	ldr	x8, [sp, #64]
	ldr	x24, [x8]
Lc591c:
	mov	x20, #0
	adrp	x8, #3530752
	ldr	x21, [x8, #968]  // sel isKeyWindow
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
Lc5930:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Lc5948
	mov	x0, x25
	bl	imp_objc_enumerationMutation
Lc5948:
	ldr	x8, [sp, #56]
	ldr	x26, [x8, x20, lsl #3]
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lc599c
	add	x20, x20, #1
	cmp	x28, x20
	b.ne	Lc5930
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x0, x25
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lc591c
Lc5988:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x24, [sp, #24]
	ldr	x25, [sp, #8]
	b	Lc59bc
Lc599c:
	mov	x0, x26
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	ldr	x24, [sp, #24]
	ldr	x25, [sp, #8]
	cbnz	x21, Lc59e4
Lc59bc:
	add	x19, x19, #1
	cmp	x19, x25
	b.ne	Lc5898
	add	x2, sp, #112
	sub	x3, x29, #224
	ldp	x0, x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lc586c
Lc59e0:
	mov	x21, #0
Lc59e4:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	adrp	x8, #3530752
	ldr	x1, [x8, #976]  // sel rootViewController
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x22, #3526656
	ldr	x23, [x22, #3816]  // sel presentedViewController
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, Lc5af0
	adrp	x8, #3530752
	ldr	x20, [x8, #1296]  // sel isBeingDismissed
	ldr	x22, [x22, #3816]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w26, #0, Lc5af8
Lc5a6c:
	mov	x24, x19
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Lc5aec
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x23, x22
	tbz	w25, #0, Lc5a6c
	b	Lc5af8
Lc5aec:
	mov	x24, #0
Lc5af0:
	mov	x0, x24
	bl	imp_objc_release
Lc5af8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_autorelease
	ldur	x8, [x29, #-96]
	adrp	x9, #3174400
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc5b44
	mov	x0, x19
	add	sp, sp, #448
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
Lc5b44:
	bl	imp___stack_chk_fail

// @function c5b48 CLDDownloader +findAwemeFromView: @24@0:8@16
CLDDownloader_class_findAwemeFromView__c5b48:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2592768
	add	x0, x0, #3913
	bl	imp_objc_getClass
	cbz	x0, Lc5c00
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x0, Lc5bf8
	adrp	x8, #3538944
	ldr	x23, [x8, #2968]  // sel scanObject:forClass:
	adrp	x8, #3530752
	ldr	x24, [x8, #1592]  // sel nextResponder
	mov	w26, #15
Lc5ba8:
	subs	w26, w26, #1
	b.eq	Lc5bf8
	mov	x0, x21
	mov	x1, x23
	mov	x2, x20
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, Lc5c08
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x25
	cbnz	x25, Lc5ba8
Lc5bf8:
	mov	x25, #0
	b	Lc5c0c
Lc5c00:
	mov	x25, #0
	b	Lc5c14
Lc5c08:
	mov	x25, x0
Lc5c0c:
	mov	x0, x20
	bl	imp_objc_release
Lc5c14:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function c5c38 CLDDownloader +scanObject:forClass: @32@0:8@16#24
CLDDownloader_class_scanObject_forClass__c5c38:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x3
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, Lc5d24
	str	wzr, [sp, #12]
	mov	x0, x19
	bl	imp_object_getClass
	add	x1, sp, #12
	bl	imp_class_copyIvarList
	mov	x21, x0
	ldr	w8, [sp, #12]
	cbz	w8, Lc5d2c
	mov	x25, #0
	adrp	x8, #3526656
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
Lc5c94:
	ldr	x0, [x21, x25, lsl #3]
	bl	imp_ivar_getTypeEncoding
	cbz	x0, Lc5d08
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	Lc5d08
	ldr	x1, [x21, x25, lsl #3]
	mov	x0, x19
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, Lc5ce4
	mov	x0, x24
	bl	imp_objc_retain
	mov	x23, x0
	b	Lc5ce8
Lc5ce4:
	mov	x23, #0
Lc5ce8:
	mov	x0, x24
	bl	imp_objc_release
	cbz	x23, Lc5d10
	b	Lc5d30
	cmp	w1, #1
	b.ne	Lc5d60
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
Lc5d08:
	mov	x23, #0
	cbnz	x23, Lc5d30
Lc5d10:
	add	x25, x25, #1
	ldr	w8, [sp, #12]
	cmp	x25, x8
	b.lo	Lc5c94
	b	Lc5d30
Lc5d24:
	mov	x23, #0
	b	Lc5d38
Lc5d2c:
	mov	x23, #0
Lc5d30:
	mov	x0, x21
	bl	imp_free
Lc5d38:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue
Lc5d60:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function c5db0 CLDDownloader -audioFileName @16@0:8
CLDDownloader_audioFileName_c5db0:
	mov	w2, #40
	mov	w3, #0
	b	imp_objc_getProperty

// @function c5dbc CLDDownloader -setAudioFileName: v24@0:8@16
CLDDownloader_setAudioFileName__c5dbc:
	mov	w3, #40
	b	imp_objc_setProperty_nonatomic_copy

// @function c5dd8 CLDDownloader -.cxx_destruct v16@0:8
CLDDownloader__cxx_destruct_c5dd8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #48
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #40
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
