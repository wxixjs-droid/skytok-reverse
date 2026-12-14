// @function 6390   
sub_6390:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #3360
	adrp	x8, #3956736
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_autoreleasePoolPush
	mov	x23, x0
	bl	sub_1ad14c
	bl	sub_3df60
	cbz	w0, L648c
	adrp	x8, #4333568
	ldr	x19, [x8, #2560]
	nop
	ldr	x0, [x8, #2624]
	adrp	x8, #4308992
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4308992
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adrp	x2, #4050944  // str "SkyTokDisplayVersion"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4333568
	ldr	x0, [x8, #2632]
	adrp	x8, #4308992
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4308992
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L7b00
	adrp	x8, #4308992
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x21, #4050944  // str "2.1.67"
	add	x21, x21, #4064
	cbz	x0, L7b08
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #24
	csel	x21, x20, x21, lo
	b	L7b08
L648c:
	str	x23, [sp, #648]
	adrp	x8, #4333568
	ldr	x0, [x8, #2568]
	adrp	x8, #4308992
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #680]
	adrp	x8, #4050944  // str "feature.downloads"
	add	x8, x8, #416
	str	x8, [sp, #1792]
	adrp	x27, #4333568
	ldr	x0, [x27, #2576]
	adrp	x8, #4308992
	ldr	x23, [x8, #2728]  // sel numberWithBool:
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #672]
	str	x0, [sp, #2568]
	adrp	x8, #4050944  // str "update.notify"
	add	x8, x8, #448
	str	x8, [sp, #1800]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #664]
	str	x0, [sp, #2576]
	adrp	x8, #4050944  // str "feature.hideAds"
	add	x8, x8, #480
	str	x8, [sp, #1808]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #656]
	str	x0, [sp, #2584]
	adrp	x8, #4050944  // str "feature.hideLive"
	add	x8, x8, #512
	str	x8, [sp, #1816]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #640]
	str	x0, [sp, #2592]
	adrp	x8, #4050944  // str "feature.hideAI"
	add	x8, x8, #544
	str	x8, [sp, #1824]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #632]
	str	x0, [sp, #2600]
	adrp	x8, #4050944  // str "feature.ghost"
	add	x8, x8, #576
	str	x8, [sp, #1832]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #624]
	str	x0, [sp, #2608]
	adrp	x8, #4050944  // str "fun.zeroG"
	add	x8, x8, #608
	str	x8, [sp, #1840]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #616]
	str	x0, [sp, #2616]
	adrp	x8, #4050944  // str "video.ambient"
	add	x8, x8, #640
	str	x8, [sp, #1848]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #608]
	str	x0, [sp, #2624]
	adrp	x8, #4050944  // str "feature.keepDeleted"
	add	x8, x8, #672
	str	x8, [sp, #1856]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #600]
	str	x0, [sp, #2632]
	adrp	x8, #4050944  // str "typing.style"
	add	x8, x8, #704
	str	x8, [sp, #1864]
	ldr	x0, [x27, #2576]
	adrp	x8, #4308992
	ldr	x22, [x8, #2736]  // sel numberWithInt:
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #592]
	str	x0, [sp, #2640]
	adrp	x8, #4050944  // str "typing.speed"
	add	x8, x8, #736
	str	x8, [sp, #1872]
	ldr	x0, [x27, #2576]
	adrp	x8, #4308992
	ldr	x21, [x8, #2744]  // sel numberWithDouble:
	fmov	d8, #1.00000000
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #584]
	str	x0, [sp, #2648]
	adrp	x8, #4050944  // str "typing.caret"
	add	x8, x8, #768
	str	x8, [sp, #1880]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #576]
	str	x0, [sp, #2656]
	adrp	x8, #4050944  // str "topTabs.new"
	add	x8, x8, #800
	str	x8, [sp, #1888]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #568]
	str	x0, [sp, #2664]
	adrp	x8, #4050944  // str "nick.shimmer"
	add	x8, x8, #832
	str	x8, [sp, #1896]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #560]
	str	x0, [sp, #2672]
	adrp	x8, #4050944  // str "nick.particles"
	add	x8, x8, #864
	str	x8, [sp, #1904]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #552]
	str	x0, [sp, #2680]
	adrp	x8, #4050944  // str "profile.avatarSide"
	add	x8, x8, #896
	str	x8, [sp, #1912]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #544]
	str	x0, [sp, #2688]
	adrp	x8, #4050944  // str "typing.delete"
	add	x8, x8, #928
	str	x8, [sp, #1920]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #536]
	str	x0, [sp, #2696]
	adrp	x8, #4050944  // str "feature.profileBanner"
	add	x8, x8, #960
	str	x8, [sp, #1928]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #528]
	str	x0, [sp, #2704]
	adrp	x8, #4050944  // str "feature.fillVideo"
	add	x8, x8, #992
	str	x8, [sp, #1936]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #520]
	str	x0, [sp, #2712]
	adrp	x8, #4050944  // str "feature.loader"
	add	x8, x8, #1024
	str	x8, [sp, #1944]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #512]
	str	x0, [sp, #2720]
	adrp	x8, #4050944  // str "feature.accentTint"
	add	x8, x8, #1056
	str	x8, [sp, #1952]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #504]
	str	x0, [sp, #2728]
	adrp	x8, #4050944  // str "feature.seekWave"
	add	x8, x8, #1088
	str	x8, [sp, #1960]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #496]
	str	x0, [sp, #2736]
	adrp	x8, #4050944  // str "design.style"
	add	x8, x8, #1120
	str	x8, [sp, #1968]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #488]
	str	x0, [sp, #2744]
	adrp	x8, #4050944  // str "feature.mood"
	add	x8, x8, #1152
	str	x8, [sp, #1976]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #480]
	str	x0, [sp, #2752]
	adrp	x8, #4050944  // str "feature.adaptiveUI"
	add	x8, x8, #1184
	str	x8, [sp, #1984]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #472]
	str	x0, [sp, #2760]
	adrp	x8, #4050944  // str "mood.vibe"
	add	x8, x8, #1216
	str	x8, [sp, #1992]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #464]
	str	x0, [sp, #2768]
	adrp	x8, #4050944  // str "fun.proMotion"
	add	x8, x8, #1248
	str	x8, [sp, #2000]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #456]
	str	x0, [sp, #2776]
	adrp	x8, #4050944  // str "fun.motionCues"
	add	x8, x8, #1280
	str	x8, [sp, #2008]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #448]
	str	x0, [sp, #2784]
	adrp	x8, #4050944  // str "feature.autoScroll"
	add	x8, x8, #1312
	str	x8, [sp, #2016]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #440]
	str	x0, [sp, #2792]
	adrp	x8, #4050944  // str "autoScroll.mode"
	add	x8, x8, #1344
	str	x8, [sp, #2024]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #432]
	str	x0, [sp, #2800]
	adrp	x8, #4050944  // str "autoScroll.seconds"
	add	x8, x8, #1376
	str	x8, [sp, #2032]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #15
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #424]
	str	x0, [sp, #2808]
	adrp	x8, #4050944  // str "autoScroll.photos"
	add	x8, x8, #1408
	str	x8, [sp, #2040]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #416]
	str	x0, [sp, #2816]
	adrp	x8, #4050944  // str "autoScroll.photoSeconds"
	add	x8, x8, #1440
	str	x8, [sp, #2048]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]
	str	x0, [sp, #2824]
	adrp	x8, #4050944  // str "like.anim"
	add	x8, x8, #1472
	str	x8, [sp, #2056]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #400]
	str	x0, [sp, #2832]
	adrp	x8, #4050944  // str "feature.chatFolders"
	add	x8, x8, #1504
	str	x8, [sp, #2064]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]
	str	x0, [sp, #2840]
	adrp	x8, #4050944  // str "feature.undoSend"
	add	x8, x8, #1536
	str	x8, [sp, #2072]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]
	str	x0, [sp, #2848]
	adrp	x8, #4050944  // str "accent.saturation"
	add	x8, x8, #1568
	str	x8, [sp, #2080]
	ldr	x0, [x27, #2576]
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]
	str	x0, [sp, #2856]
	adrp	x8, #4050944  // str "feature.accentSurfaces"
	add	x8, x8, #1600
	str	x8, [sp, #2088]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #368]
	str	x0, [sp, #2864]
	adrp	x8, #4050944  // str "feature.accentText"
	add	x8, x8, #1632
	str	x8, [sp, #2096]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]
	str	x0, [sp, #2872]
	adrp	x8, #4050944  // str "fun.motionBlur"
	add	x8, x8, #1664
	str	x8, [sp, #2104]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]
	str	x0, [sp, #2880]
	adrp	x8, #4050944  // str "feature.videoMeta"
	add	x8, x8, #1696
	str	x8, [sp, #2112]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]
	str	x0, [sp, #2888]
	adrp	x8, #4050944  // str "feature.roundCovers"
	add	x8, x8, #1728
	str	x8, [sp, #2120]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]
	str	x0, [sp, #2896]
	adrp	x8, #4050944  // str "covers.radius"
	add	x8, x8, #1760
	str	x8, [sp, #2128]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #12
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]
	str	x0, [sp, #2904]
	adrp	x8, #4050944  // str "feature.readAll"
	add	x8, x8, #1792
	str	x8, [sp, #2136]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]
	str	x0, [sp, #2912]
	adrp	x8, #4050944  // str "chat.exactTime"
	add	x8, x8, #1824
	str	x8, [sp, #2144]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]
	str	x0, [sp, #2920]
	adrp	x8, #4050944  // str "badges.peer"
	add	x8, x8, #1856
	str	x8, [sp, #2152]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]
	str	x0, [sp, #2928]
	adrp	x8, #4050944  // str "mood.feed"
	add	x8, x8, #1888
	str	x8, [sp, #2160]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]
	str	x0, [sp, #2936]
	adrp	x8, #4050944  // str "fx.press"
	add	x8, x8, #1920
	str	x8, [sp, #2168]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	str	x0, [sp, #2944]
	adrp	x8, #4050944  // str "fx.follow"
	add	x8, x8, #1952
	str	x8, [sp, #2176]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]
	str	x0, [sp, #2952]
	adrp	x8, #4050944  // str "fx.lists"
	add	x8, x8, #1984
	str	x8, [sp, #2184]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]
	str	x0, [sp, #2960]
	adrp	x8, #4050944  // str "fx.strength"
	add	x8, x8, #2016
	str	x8, [sp, #2192]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]
	str	x0, [sp, #2968]
	adrp	x8, #4050944  // str "feature.konata"
	add	x8, x8, #2048
	str	x8, [sp, #2200]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]
	str	x0, [sp, #2976]
	adrp	x8, #4050944  // str "konata.volume"
	add	x8, x8, #2080
	str	x8, [sp, #2208]
	ldr	x0, [x27, #2576]
	adrp	x8, #2465792
	ldr	d0, [x8, #1568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	str	x0, [sp, #2984]
	adrp	x8, #4050944  // str "konata.count"
	add	x8, x8, #2112
	str	x8, [sp, #2216]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]
	str	x0, [sp, #2992]
	adrp	x8, #4050944  // str "konata.offset"
	add	x8, x8, #2144
	str	x8, [sp, #2224]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	str	x0, [sp, #3000]
	adrp	x8, #4050944  // str "konata.size"
	add	x8, x8, #2176
	str	x8, [sp, #2232]
	ldr	x0, [x27, #2576]
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]
	adrp	x8, #4050944  // str "app.language"
	add	x8, x8, #2208
	adrp	x9, #4050944  // str "auto"
	add	x9, x9, #2240
	str	x0, [sp, #3008]
	str	x9, [sp, #3016]
	adrp	x9, #4050944  // str "like.accent"
	add	x9, x9, #2272
	str	x8, [sp, #2240]
	str	x9, [sp, #2248]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]
	str	x0, [sp, #3024]
	adrp	x8, #4050944  // str "pip.keep"
	add	x8, x8, #2304
	str	x8, [sp, #2256]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	adrp	x8, #4050944  // str "emoji.font"
	add	x8, x8, #2336
	adrp	x19, #4050944  // str ""
	add	x19, x19, #2368
	str	x0, [sp, #3032]
	str	x19, [sp, #3040]
	adrp	x9, #4050944  // str "feature.feedTopTabs"
	add	x9, x9, #2400
	str	x8, [sp, #2264]
	str	x9, [sp, #2272]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	str	x0, [sp, #3048]
	adrp	x8, #4050944  // str "comments.repost"
	add	x8, x8, #2432
	str	x8, [sp, #2280]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]
	str	x0, [sp, #3056]
	adrp	x8, #4050944  // str "links.clipboard"
	add	x8, x8, #2464
	str	x8, [sp, #2288]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	str	x0, [sp, #3064]
	adrp	x8, #4050944  // str "offline.count"
	add	x8, x8, #2496
	str	x8, [sp, #2296]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]
	str	x0, [sp, #3072]
	adrp	x8, #4050944  // str "comments.expandAll"
	add	x8, x8, #2528
	str	x8, [sp, #2304]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	str	x0, [sp, #3080]
	adrp	x8, #4050944  // str "feature.hashtagFilter"
	add	x8, x8, #2560
	str	x8, [sp, #2312]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	str	x0, [sp, #3088]
	adrp	x8, #4046848  // str "feed.hashtags"
	add	x8, x8, #2592
	str	x8, [sp, #2320]
	adrp	x8, #3952640
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	str	x8, [sp, #3096]
	adrp	x8, #4046848  // str "avatar.spin"
	add	x8, x8, #2624
	str	x8, [sp, #2328]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	str	x0, [sp, #3104]
	adrp	x8, #4046848  // str "stickers.round"
	add	x8, x8, #2656
	str	x8, [sp, #2336]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	str	x0, [sp, #3112]
	adrp	x8, #4046848  // str "feature.descInfo"
	add	x8, x8, #2688
	str	x8, [sp, #2344]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	str	x0, [sp, #3120]
	adrp	x8, #4046848  // str "avatar.spinSpeed"
	add	x8, x8, #2720
	str	x8, [sp, #2352]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	str	x0, [sp, #3128]
	adrp	x8, #4046848  // str "konata.touch"
	add	x8, x8, #2752
	str	x8, [sp, #2360]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	str	x0, [sp, #3136]
	adrp	x8, #4046848  // str "konata.sound"
	add	x8, x8, #2784
	str	x8, [sp, #2368]
	str	x19, [sp, #3144]
	adrp	x8, #4046848  // str "konata.image"
	add	x8, x8, #2816
	str	x8, [sp, #2376]
	str	x19, [sp, #3152]
	adrp	x8, #4046848  // str "comments.copyNoAt"
	add	x8, x8, #2848
	str	x8, [sp, #2384]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	str	x0, [sp, #3160]
	adrp	x8, #4046848  // str "feature.m3TabBar"
	add	x8, x8, #2880
	str	x8, [sp, #2392]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	str	x0, [sp, #3168]
	adrp	x8, #4046848  // str "feature.exactDates"
	add	x8, x8, #2912
	str	x8, [sp, #2400]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	str	x0, [sp, #3176]
	adrp	x8, #4046848  // str "feature.m3Profile"
	add	x8, x8, #2944
	str	x8, [sp, #2408]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	str	x0, [sp, #3184]
	adrp	x8, #4046848  // str "feature.oledShift"
	add	x8, x8, #2976
	str	x8, [sp, #2416]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	str	x0, [sp, #3192]
	adrp	x8, #4046848  // str "oled.intensity"
	add	x8, x8, #3008
	str	x8, [sp, #2424]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	str	x0, [sp, #3200]
	adrp	x8, #4046848  // str "feature.globalFont"
	add	x8, x8, #3040
	str	x8, [sp, #2432]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	str	x0, [sp, #3208]
	adrp	x8, #4046848  // str "font.scalePct"
	add	x8, x8, #3072
	str	x8, [sp, #2440]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #100
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	str	x0, [sp, #3216]
	adrp	x8, #4046848  // str "font.family"
	add	x8, x8, #3104
	str	x8, [sp, #2448]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	str	x0, [sp, #3224]
	adrp	x8, #4046848  // str "font.custom"
	add	x8, x8, #3136
	str	x8, [sp, #2456]
	str	x19, [sp, #3232]
	adrp	x8, #4046848  // str "feature.avatarShape"
	add	x8, x8, #3168
	str	x8, [sp, #2464]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	str	x0, [sp, #3240]
	adrp	x8, #4046848  // str "avatar.shape"
	add	x8, x8, #3200
	str	x8, [sp, #2472]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #3248]
	adrp	x8, #4046848  // str "avatar.border"
	add	x8, x8, #3232
	str	x8, [sp, #2480]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #3256]
	adrp	x8, #4046848  // str "avatar.borderColor"
	add	x8, x8, #3264
	adrp	x9, #4046848  // str "000000"
	add	x9, x9, #3296
	str	x8, [sp, #2488]
	str	x9, [sp, #3264]
	adrp	x8, #4046848  // str "avatar.banners"
	add	x8, x8, #3328
	str	x8, [sp, #2496]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #3272]
	adrp	x8, #4046848  // str "feature.badges"
	add	x8, x8, #3360
	str	x8, [sp, #2504]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #3280]
	adrp	x8, #4046848  // str "feature.regionSpoof"
	add	x8, x8, #3392
	str	x8, [sp, #2512]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #3288]
	adrp	x8, #4046848  // str "region.index"
	add	x8, x8, #3424
	str	x8, [sp, #2520]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #3296]
	adrp	x8, #4046848  // str "feature.streak"
	add	x8, x8, #3456
	str	x8, [sp, #2528]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #3304]
	adrp	x8, #4046848  // str "streak.stickerID"
	add	x8, x8, #3488
	str	x8, [sp, #2536]
	adrp	x9, #4046848  // str ""
	add	x9, x9, #2368
	str	x9, [sp, #3312]
	adrp	x8, #4046848  // str "streak.stickerURL"
	add	x8, x8, #3520
	str	x8, [sp, #2544]
	str	x9, [sp, #3320]
	adrp	x8, #4046848  // str "streak.text"
	add	x8, x8, #3552
	adrp	x9, #4046848  // str "\ud83d\udd25"
	add	x9, x9, #3584
	str	x8, [sp, #2552]
	str	x9, [sp, #3328]
	adrp	x8, #4046848  // str "streak.thresholdHours"
	add	x8, x8, #3616
	str	x8, [sp, #2560]
	ldr	x0, [x27, #2576]
	mov	x1, x22
	mov	w2, #8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #3336]
	adrp	x8, #4329472
	ldr	x0, [x8, #2584]
	adrp	x8, #4304896
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #2568
	add	x3, sp, #1792
	mov	w4, #97
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4304896
	ldr	x1, [x8, #2760]  // sel registerDefaults:
	ldr	x0, [sp, #680]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x0, [sp, #296]
	bl	imp_objc_release
	ldr	x0, [sp, #304]
	bl	imp_objc_release
	ldr	x0, [sp, #312]
	bl	imp_objc_release
	ldr	x0, [sp, #320]
	bl	imp_objc_release
	ldr	x0, [sp, #328]
	bl	imp_objc_release
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	ldr	x0, [sp, #344]
	bl	imp_objc_release
	ldr	x0, [sp, #352]
	bl	imp_objc_release
	ldr	x0, [sp, #360]
	bl	imp_objc_release
	ldr	x0, [sp, #368]
	bl	imp_objc_release
	ldr	x0, [sp, #376]
	bl	imp_objc_release
	ldr	x0, [sp, #384]
	bl	imp_objc_release
	ldr	x0, [sp, #392]
	bl	imp_objc_release
	ldr	x0, [sp, #400]
	bl	imp_objc_release
	ldr	x0, [sp, #408]
	bl	imp_objc_release
	ldr	x0, [sp, #416]
	bl	imp_objc_release
	ldr	x0, [sp, #424]
	bl	imp_objc_release
	ldr	x0, [sp, #432]
	bl	imp_objc_release
	ldr	x0, [sp, #440]
	bl	imp_objc_release
	ldr	x0, [sp, #448]
	bl	imp_objc_release
	ldr	x0, [sp, #456]
	bl	imp_objc_release
	ldr	x0, [sp, #464]
	bl	imp_objc_release
	ldr	x0, [sp, #472]
	bl	imp_objc_release
	ldr	x0, [sp, #480]
	bl	imp_objc_release
	ldr	x0, [sp, #488]
	bl	imp_objc_release
	ldr	x0, [sp, #496]
	bl	imp_objc_release
	ldr	x0, [sp, #504]
	bl	imp_objc_release
	ldr	x0, [sp, #512]
	bl	imp_objc_release
	ldr	x0, [sp, #520]
	bl	imp_objc_release
	ldr	x0, [sp, #528]
	bl	imp_objc_release
	ldr	x0, [sp, #536]
	bl	imp_objc_release
	ldr	x0, [sp, #544]
	bl	imp_objc_release
	ldr	x0, [sp, #552]
	bl	imp_objc_release
	ldr	x0, [sp, #560]
	bl	imp_objc_release
	ldr	x0, [sp, #568]
	bl	imp_objc_release
	ldr	x0, [sp, #576]
	bl	imp_objc_release
	ldr	x0, [sp, #584]
	bl	imp_objc_release
	ldr	x0, [sp, #592]
	bl	imp_objc_release
	ldr	x0, [sp, #600]
	bl	imp_objc_release
	ldr	x0, [sp, #608]
	bl	imp_objc_release
	ldr	x0, [sp, #616]
	bl	imp_objc_release
	ldr	x0, [sp, #624]
	bl	imp_objc_release
	ldr	x0, [sp, #632]
	bl	imp_objc_release
	ldr	x0, [sp, #640]
	bl	imp_objc_release
	ldr	x0, [sp, #656]
	bl	imp_objc_release
	ldr	x0, [sp, #664]
	bl	imp_objc_release
	ldr	x0, [sp, #672]
	bl	imp_objc_release
	ldr	x0, [sp, #680]
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #976]
	stp	q0, q0, [sp, #944]
	adrp	x8, #4046848  // str "feature.fillVideo"
	add	x8, x8, #992
	str	x8, [sp, #1648]
	adrp	x8, #4046848  // str "feature.loader"
	add	x8, x8, #1024
	str	x8, [sp, #1656]
	adrp	x8, #4329472
	ldr	x0, [x8, #2592]
	adrp	x8, #4304896
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #1648
	str	x1, [sp, #664]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4304896
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #944
	add	x3, sp, #1664
	str	x1, [sp, #672]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L78f0
	mov	x23, x0
	ldr	x8, [sp, #960]
	ldr	x28, [x8]
L7824:
	mov	x19, #0
	adrp	x8, #4304896
	ldr	x24, [x8, #2784]  // sel boolForKey:
	nop
	ldr	x25, [x8, #2792]
L7838:
	ldr	x8, [sp, #960]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L7850
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L7850:
	ldr	x8, [sp, #952]
	ldr	x26, [x8, x19, lsl #3]
	adrp	x8, #4329472
	ldr	x0, [x8, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w27, #0, L78c4
	adrp	x8, #4329472
	ldr	x0, [x8, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x25
	mov	w2, #1
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L78c4:
	add	x19, x19, #1
	cmp	x19, x23
	b.lo	L7838
	add	x2, sp, #944
	add	x3, sp, #1664
	mov	x0, x22
	ldr	x1, [sp, #672]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L7824
L78f0:
	mov	x0, x22
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #912]
	stp	q0, q0, [sp, #880]
	adrp	x8, #4046848  // str "feature.profileBanner"
	add	x8, x8, #960
	str	x8, [sp, #1504]
	adrp	x8, #4046848  // str "pip.keep"
	add	x8, x8, #2304
	str	x8, [sp, #1512]
	adrp	x8, #4329472
	ldr	x0, [x8, #2592]
	add	x2, sp, #1504
	ldr	x1, [sp, #664]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x2, sp, #880
	add	x3, sp, #1520
	ldr	x1, [sp, #672]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L7a30
	mov	x23, x0
	ldr	x8, [sp, #896]
	ldr	x28, [x8]
L7964:
	mov	x19, #0
	adrp	x8, #4304896
	ldr	x24, [x8, #2784]  // sel boolForKey:
	nop
	ldr	x25, [x8, #2792]
L7978:
	ldr	x8, [sp, #896]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L7990
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L7990:
	ldr	x8, [sp, #888]
	ldr	x26, [x8, x19, lsl #3]
	adrp	x8, #4329472
	ldr	x0, [x8, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w27, #0, L7a04
	adrp	x8, #4329472
	ldr	x0, [x8, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x25
	mov	w2, #1
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L7a04:
	add	x19, x19, #1
	cmp	x19, x23
	b.lo	L7978
	add	x2, sp, #880
	add	x3, sp, #1520
	mov	x0, x22
	ldr	x1, [sp, #672]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L7964
L7a30:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x19, #4329472
	ldr	x0, [x19, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4304896
	ldr	x22, [x8, #2800]  // sel objectForKey:
	adrp	x2, #4046848  // str "comments.repost"
	add	x2, x2, #2432
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x23, L7ac0
	ldr	x0, [x19, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4304896
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #4046848  // str "comments.repost"
	add	x3, x3, #2432
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L7ac0:
	ldr	x0, [x19, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #4046848  // str "avatar.hideThoughts"
	add	x2, x2, #3648
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x24, #4304896
	cbz	x0, L7b4c
	bl	imp_objc_release
	b	L7bc0
L7b00:
	adrp	x21, #4046848  // str "2.1.67"
	add	x21, x21, #4064
L7b08:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4304896
	ldr	x1, [x8, #2712]  // sel log:
	str	x21, [sp]
	adrp	x2, #4046848  // str "skytok %@: version revoked on the server \u2014 mod off, TikTok runs plain"
	add	x2, x2, #384
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	bl	sub_1ac274
	bl	sub_1ac480
	b	L84a4
L7b4c:
	ldr	x0, [x19, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x24, #2808]
	adrp	x2, #4046848  // str "avatar.frame"
	add	x2, x2, #3680
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cmp	x24, #1
	b.lt	L7bc8
	ldr	x0, [x19, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4304896
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #4046848  // str "avatar.hideThoughts"
	add	x3, x3, #3648
	mov	w2, #1
	bl	imp_objc_msgSend
L7bc0:
	mov	x0, x23
	bl	imp_objc_release
L7bc8:
	ldr	x0, [x19, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x28, #4046848  // str "design.prevAccent"
	add	x28, x28, #3712
	mov	x1, x22
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x24, #4046848  // str "design.system"
	add	x24, x24, #3744
	mov	x0, x25
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	imp_objc_release
	adrp	x8, #4304896
	ldr	x1, [x8, #2816]  // sel accent
	mov	x0, x25
	str	x1, [sp, #656]
	bl	imp_objc_msgSend
	cmp	x0, #6
	b.ne	L7c90
	adrp	x8, #4304896
	ldr	x21, [x8, #2824]  // sel integerValue
	nop
	ldr	x1, [x8, #2832]
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L7c7c
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	cmp	x0, #5
	b.ls	L7c80
L7c7c:
	mov	w2, #4
L7c80:
	adrp	x8, #4304896
	ldr	x1, [x8, #2840]  // sel setAccent:
	mov	x0, x25
	bl	imp_objc_msgSend
L7c90:
	str	x19, [sp, #640]
	str	x22, [sp, #680]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #848]
	stp	q0, q0, [sp, #816]
	adrp	x8, #4046848  // str "design.theme"
	add	x8, x8, #3776
	str	x24, [sp, #1336]
	str	x8, [sp, #1344]
	adrp	x8, #4046848  // str "design.lastGood"
	add	x8, x8, #3808
	str	x8, [sp, #1352]
	str	x28, [sp, #1360]
	adrp	x8, #4046848  // str "theme.custom"
	add	x8, x8, #3840
	str	x8, [sp, #1368]
	adrp	x8, #4329472
	ldr	x0, [x8, #2592]
	add	x2, sp, #1336
	ldr	x1, [sp, #664]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	add	x2, sp, #816
	add	x3, sp, #1376
	ldr	x1, [sp, #672]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L7da8
	mov	x24, x0
	ldr	x8, [sp, #832]
	ldr	x19, [x8]
L7d18:
	mov	x22, #0
	adrp	x8, #4304896
	ldr	x23, [x8, #2848]  // sel setObject:forKey:
L7d24:
	ldr	x8, [sp, #832]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L7d3c
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L7d3c:
	ldr	x8, [sp, #824]
	ldr	x21, [x8, x22, lsl #3]
	mov	x0, x25
	ldr	x1, [sp, #680]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	cbz	x26, L7d7c
	mov	x0, x25
	mov	x1, x23
	mov	x2, #0
	mov	x3, x21
	bl	imp_objc_msgSend
L7d7c:
	add	x22, x22, #1
	cmp	x22, x24
	b.lo	L7d24
	add	x2, sp, #816
	add	x3, sp, #1376
	mov	x0, x28
	ldr	x1, [sp, #672]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L7d18
L7da8:
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #4329472
	adrp	x19, #4304896
	cbz	x27, L7de4
	ldr	x21, [x8, #2560]
	mov	x0, x25
	ldr	x1, [sp, #656]
	bl	imp_objc_msgSend
	ldr	x1, [x19, #2712]
	str	x0, [sp]
	adrp	x2, #4046848  // str "design systems removed (0.80): back to Material 3, accent %ld"
	add	x2, x2, #3872
	mov	x0, x21
	bl	imp_objc_msgSend
L7de4:
	ldr	x0, [sp, #640]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #784]
	stp	q0, q0, [sp, #752]
	adrp	x8, #4046848  // str "feature.mood"
	add	x8, x8, #1152
	str	x8, [sp, #1176]
	adrp	x8, #4046848  // str "feature.adaptiveUI"
	add	x8, x8, #1184
	str	x8, [sp, #1184]
	adrp	x8, #4046848  // str "fx.follow"
	add	x8, x8, #1952
	str	x8, [sp, #1192]
	adrp	x8, #4046848  // str "fx.lists"
	add	x8, x8, #1984
	str	x8, [sp, #1200]
	adrp	x8, #4329472
	ldr	x0, [x8, #2592]
	add	x2, sp, #1176
	ldr	x1, [sp, #664]
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #752
	add	x3, sp, #1208
	ldr	x1, [sp, #672]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x28, #4329472
	cbz	x0, L7f48
	mov	x26, x0
	ldr	x8, [sp, #768]
	ldr	x19, [x8]
L7e7c:
	mov	x22, #0
	adrp	x8, #4304896
	ldr	x24, [x8, #2784]  // sel boolForKey:
	nop
	ldr	x27, [x8, #2792]
L7e90:
	ldr	x8, [sp, #768]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L7ea8
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L7ea8:
	ldr	x8, [sp, #760]
	ldr	x23, [x8, x22, lsl #3]
	ldr	x0, [x28, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w28, L7f18
	adrp	x8, #4329472
	ldr	x0, [x8, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x27
	mov	w2, #0
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L7f18:
	add	x22, x22, #1
	cmp	x22, x26
	adrp	x28, #4329472
	b.lo	L7e90
	add	x2, sp, #752
	add	x3, sp, #1208
	mov	x0, x25
	ldr	x1, [sp, #672]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L7e7c
L7f48:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x28, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4304896
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #4046848  // str "avatar.frame"
	add	x2, x2, #3680
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x23, L7fc4
	ldr	x0, [x28, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4304896
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #4046848  // str "avatar.frame"
	add	x3, x3, #3680
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L7fc4:
	ldr	x0, [x28, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4304896
	ldr	x25, [x8, #2784]  // sel boolForKey:
	adrp	x2, #4046848  // str "avatar.border"
	add	x2, x2, #3232
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w23, L803c
	ldr	x0, [x28, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #4042752  // str "avatar.border"
	add	x3, x3, #3232
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L803c:
	ldr	x0, [x28, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #4042752  // str "app.languageFollows"
	add	x2, x2, #3904
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w23, #0, L80e8
	ldr	x0, [x28, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x2, #4042752  // str "auto"
	add	x2, x2, #2240
	adrp	x3, #4042752  // str "app.language"
	add	x3, x3, #2208
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x28, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #4042752  // str "app.languageFollows"
	add	x3, x3, #3904
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L80e8:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #720]
	stp	q0, q0, [sp, #688]
	adrp	x8, #4042752  // str "feature.accentTint"
	add	x8, x8, #1056
	str	x8, [sp, #1008]
	adrp	x8, #4042752  // str "feature.accentText"
	add	x8, x8, #1632
	str	x8, [sp, #1016]
	adrp	x8, #4042752  // str "feature.seekWave"
	add	x8, x8, #1088
	str	x8, [sp, #1024]
	adrp	x8, #4042752  // str "feature.feedTopTabs"
	add	x8, x8, #2400
	str	x8, [sp, #1032]
	adrp	x8, #4042752  // str "avatar.hideThoughts"
	add	x8, x8, #3648
	str	x8, [sp, #1040]
	adrp	x8, #4325376
	ldr	x0, [x8, #2592]
	add	x2, sp, #1008
	ldr	x1, [sp, #664]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #688
	add	x3, sp, #1048
	ldr	x1, [sp, #672]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L823c
	mov	x24, x0
	ldr	x8, [sp, #704]
	ldr	x19, [x8]
L8178:
	mov	x22, #0
	adrp	x8, #4300800
	ldr	x26, [x8, #2792]  // sel setBool:forKey:
L8184:
	ldr	x8, [sp, #704]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L819c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L819c:
	ldr	x8, [sp, #696]
	ldr	x23, [x8, x22, lsl #3]
	ldr	x0, [x28, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	tbnz	w28, #0, L820c
	adrp	x8, #4325376
	ldr	x0, [x8, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x26
	mov	w2, #1
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
L820c:
	add	x22, x22, #1
	cmp	x22, x24
	adrp	x28, #4325376
	b.lo	L8184
	add	x2, sp, #688
	add	x3, sp, #1048
	mov	x0, x21
	ldr	x1, [sp, #672]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L8178
L823c:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4325376
	ldr	x27, [x8, #2560]
	nop
	ldr	x0, [x8, #2624]
	adrp	x8, #4300800
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adrp	x2, #4042752  // str "SkyTokDisplayVersion"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4325376
	ldr	x0, [x8, #2632]
	adrp	x8, #4300800
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	w0, L82fc
	adrp	x8, #4300800
	ldr	x23, [x8, #2944]  // sel length
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x21, #4042752  // str "2.1.67"
	add	x21, x21, #4064
	ldr	x19, [sp, #680]
	cbz	x0, L8308
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #24
	csel	x21, x24, x21, lo
	b	L8308
L82fc:
	adrp	x21, #4042752  // str "2.1.67"
	add	x21, x21, #4064
	ldr	x19, [sp, #680]
L8308:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x28, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #2864]  // sel mode
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x0, [x28, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #656]
	bl	imp_objc_msgSend
	mov	x26, x0
	ldr	x0, [x28, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #4042752  // str "accent.custom"
	add	x2, x2, #3968
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4042752  // str "-"
	add	x8, x8, #4000
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #4300800
	ldr	x1, [x9, #2712]  // sel log:
	stp	x26, x8, [sp, #24]
	mov	w8, #176
	stp	x8, x23, [sp, #8]
	str	x21, [sp]
	adrp	x2, #4042752  // str "skytok %@ (\u0441\u0431\u043e\u0440\u043a\u0430 %d) loaded (mode=%ld accent=%ld custom=%@)"
	add	x2, x2, #3936
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, #0
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	bl	sub_d5440
	bl	sub_decfc
	bl	sub_158220
	bl	sub_1ac274
	bl	sub_1ac480
	bl	sub_1ad82c
	mov	x0, #0
	mov	w1, #10240
	movk	w1, #61035, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #3948544
	ldr	x1, [x1, #808]
	adrp	x2, #3948544
	add	x2, x2, #2080
	bl	imp_dispatch_after
	adrp	x8, #4325376
	ldr	x0, [x8, #2616]
	adrp	x8, #4300800
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4014080
	nop
	ldr	x2, [x8, #160]
	adrp	x8, #4300800
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #3948544
	add	x5, x5, #2144
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x19
	bl	imp_objc_release
	ldr	x23, [sp, #648]
L84a4:
	mov	x0, x23
	bl	imp_objc_autoreleasePoolPop
	ldur	x8, [x29, #-112]
	adrp	x9, #3948544
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L84e8
	add	sp, sp, #3360
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L84e8:
	bl	imp___stack_chk_fail

// @function 84ec   
sub_84ec:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4325376
	ldr	x0, [x8, #2600]
	adrp	x8, #4300800
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #2872]  // sel refresh
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4325376
	ldr	x0, [x8, #2608]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #2880]  // sel startAutoRenew
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	bl	sub_3afc4
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_1d0a98

// @function 8570   
sub_8570:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4325376
	ldr	x0, [x8, #2608]
	adrp	x8, #4300800
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #2896]  // sel settingsChanged
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a278   
sub_a278:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4317184
	ldr	x0, [x8, #2608]
	adrp	x8, #4292608
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4292608
	ldr	x1, [x8, #3432]  // sel ownStickers
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x19, x19, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #4292608
	ldr	x1, [x8, #3440]  // sel setItems:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4292608
	ldr	x1, [x8, #3448]  // sel reload
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function a328   
sub_a328:
	add	x1, x1, #32
	add	x0, x0, #32
	b	imp_objc_copyWeak

// @function a334   
sub_a334:
	add	x0, x0, #32
	b	imp_objc_destroyWeak

// @function a980   
sub_a980:
	sub	sp, sp, #432
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	mov	x20, x2
	mov	x24, x1
	adrp	x8, #3940352
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x27, #4341760
	ldr	x8, [x27, #664]
	cbnz	x8, Laa10
	adrp	x8, #4317184
	ldr	x0, [x8, #2768]
	adrp	x8, #4292608
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	ldr	x8, [x27, #664]
	str	x0, [x27, #664]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x27, #664]
	adrp	x8, #4292608
	ldr	x1, [x8, #3832]  // sel setCountLimit:
	mov	w2, #120
	bl	imp_objc_msgSend
Laa10:
	adrp	x8, #4292608
	ldr	x25, [x8, #3496]  // sel stickerID
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4292608
	ldr	x23, [x8, #2944]  // sel length
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, Laa60
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	b	Laab4
Laa60:
	adrp	x8, #4292608
	ldr	x20, [x8, #3640]  // sel staticURL
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #4292608
	ldr	x8, [x8, #3648]  // sel animateURL
	cmp	x0, #0
	csel	x1, x8, x20, eq
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x26
	bl	imp_objc_release
Laab4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, Lab04
	ldr	x0, [x27, #664]
	adrp	x8, #4292608
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Lab18
	ldr	x8, [x21, #16]
	mov	x0, x21
	mov	x1, x20
	blr	x8
	b	Lafec
Lab04:
	ldr	x8, [x21, #16]
	mov	x0, x21
	mov	x1, #0
	blr	x8
	b	Laff4
Lab18:
	stp	x20, x28, [sp, #16]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, Lacd8
	mov	w0, #13
	mov	w1, #1
	mov	w2, #1
	bl	imp_NSSearchPathForDirectoriesInDomains
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4292608
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4292608
	ldr	x25, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #4038656  // str "skytok-stickers"
	add	x2, x2, #384
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4317184
	ldr	x0, [x8, #2776]
	adrp	x8, #4292608
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4292608
	ldr	x1, [x8, #3872]  // sel createDirectoryAtPath:withIntermediateDirectories:attributes:error:
	mov	x2, x27
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4317184
	ldr	x0, [x8, #2736]
	adrp	x8, #4292608
	ldr	x1, [x8, #3880]  // sel alphanumericCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4292608
	ldr	x1, [x8, #3888]  // sel invertedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4292608
	ldr	x1, [x8, #3896]  // sel componentsSeparatedByCharactersInSet:
	mov	x0, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4292608
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #4038656  // str "_"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4292608
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x2, #4038656  // str ".png"
	add	x2, x2, #448
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	b	Lacdc
Lacd8:
	str	xzr, [sp, #8]
Lacdc:
	str	x21, [sp, #32]
	mov	x0, x26
	bl	imp_objc_release
	str	x19, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4317184
	ldr	x0, [x8, #2784]
	adrp	x8, #4292608
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x20, [sp]
	tbz	w24, #0, Lad9c
	adrp	x8, #4292608
	ldr	x1, [x8, #3648]  // sel animateURL
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x19, #4034560  // str ""
	add	x19, x19, #2368
	cmp	x0, #0
	csel	x8, x19, x0, eq
	stur	x8, [x29, #-112]
	adrp	x8, #4292608
	ldr	x1, [x8, #3640]  // sel staticURL
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cmp	x0, #0
	csel	x8, x19, x0, eq
	stur	x8, [x29, #-104]
	adrp	x8, #4317184
	ldr	x0, [x8, #2592]
	adrp	x8, #4292608
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #112
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	b	Lae14
Lad9c:
	adrp	x8, #4292608
	ldr	x1, [x8, #3640]  // sel staticURL
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x19, #4034560  // str ""
	add	x19, x19, #2368
	cmp	x0, #0
	csel	x8, x19, x0, eq
	stur	x8, [x29, #-112]
	adrp	x8, #4292608
	ldr	x1, [x8, #3648]  // sel animateURL
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cmp	x0, #0
	csel	x8, x19, x0, eq
	stur	x8, [x29, #-104]
	adrp	x8, #4317184
	ldr	x0, [x8, #2592]
	adrp	x8, #4292608
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #112
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
Lae14:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #4292608
	ldr	x28, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x1, x28
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Laf04
	mov	x25, x0
	ldr	x8, [sp, #128]
	ldr	x21, [x8]
Lae70:
	mov	x19, #0
	adrp	x8, #4292608
	ldr	x27, [x8, #3928]  // sel containsObject:
	nop
	ldr	x22, [x8, #3936]
Lae84:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	Lae9c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
Lae9c:
	ldr	x8, [sp, #120]
	ldr	x20, [x8, x19, lsl #3]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, Laed8
	mov	x0, x26
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, Laed8
	mov	x0, x26
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
Laed8:
	add	x19, x19, #1
	cmp	x19, x25
	b.lo	Lae84
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x24
	mov	x1, x28
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, Lae70
Laf04:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	mov	w0, #25
	mov	x1, #0
	bl	imp_dispatch_get_global_queue
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3940352
	ldr	x8, [x8, #768]
	str	x8, [sp, #48]
	adrp	x8, #2449408
	ldr	d0, [x8, #1600]
	adr	x8, #5224
	nop
	str	d0, [sp, #56]
	adrp	x9, #3940352
	add	x9, x9, #2512
	stp	x8, x9, [sp, #64]
	ldr	x19, [sp, #8]
	str	x19, [sp, #80]
	ldr	x28, [sp, #24]
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #88]
	ldr	x21, [sp, #32]
	mov	x0, x21
	bl	imp_objc_retain
	stp	x0, x26, [sp, #96]
	mov	x0, x26
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	add	x1, sp, #48
	mov	x0, x20
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x19, [sp, #40]
	ldr	x20, [sp, #16]
Lafec:
	mov	x0, x20
	bl	imp_objc_release
Laff4:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3936256
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lb044
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	add	sp, sp, #432
	ret
Lb044:
	bl	imp___stack_chk_fail

// @function b048   
sub_b048:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [x20, #32]
	adrp	x8, #4288512
	ldr	x1, [x8, #3528]  // sel chosen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3496]  // sel stickerID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x20, #40]
	adrp	x8, #4288512
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	w23, Lb0ec
	add	x0, x20, #48
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
Lb0ec:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function b104   
sub_b104:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	add	x1, x19, #48
	add	x0, x20, #48
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function b13c   
sub_b13c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #48
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function b788   
sub_b788:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	add	x20, x21, #40
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3656]  // sel url
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x2, [x21, #32]
	adrp	x8, #4288512
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	w21, Lb840
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3592]  // sel image
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
Lb840:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function b858   
sub_b858:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	add	x1, x19, #40
	add	x0, x20, #40
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function b888   
sub_b888:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function bd40   
sub_bd40:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	mov	x19, x0
	adrp	x8, #4313088
	ldr	x21, [x8, #2736]
	adrp	x8, #4288512
	ldr	x22, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	mov	x0, x1
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4313088
	ldr	x0, [x8, #2568]
	adrp	x8, #4288512
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4030464  // str "\ud83d\udd25"
	add	x8, x8, #3584
	cmp	x0, #0
	csel	x2, x8, x20, eq
	adrp	x8, #4288512
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #4030464  // str "streak.text"
	add	x3, x3, #3552
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3464]  // sel reloadData
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3424]  // sel showChoice
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function be78   
sub_be78:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	add	x1, x1, #32
	add	x0, x0, #32
	bl	imp_objc_copyWeak
	add	x1, x19, #40
	add	x0, x20, #40
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function beac   
sub_beac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	add	x0, x0, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_destroyWeak

// @function bed4   
sub_bed4:
	sub	sp, sp, #176
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #4317184
	ldrsw	x9, [x9, #1752]
	ldr	x0, [x8, x9]
	adrp	x8, #3936256
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #16]
	stp	q0, q1, [x29, #-64]
	ldr	q0, [x8, #32]
	str	q0, [sp]
	stur	q0, [x29, #-32]
	adrp	x8, #4288512
	ldr	x20, [x8, #3712]  // sel setTransform:
	sub	x2, x29, #64
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #4317184
	ldrsw	x9, [x9, #1756]
	ldr	x0, [x8, x9]
	ldr	q2, [sp, #16]
	ldr	q0, [sp, #32]
	stp	q2, q0, [sp, #48]
	ldr	q0, [sp]
	str	q0, [sp, #80]
	add	x2, sp, #48
	mov	x1, x20
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	add	sp, sp, #176
	ret

// @function bf6c   
sub_bf6c:
	ldr	x0, [x1, #32]
	b	imp_objc_retain

// @function bf74   
sub_bf74:
	ldr	x0, [x0, #32]
	b	imp_objc_release

// @function c0f0   
sub_c0f0:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x1
	adrp	x8, #3932160
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4308992
	ldr	x0, [x8, #2752]
	adrp	x8, #4284416
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4308992
	ldr	x0, [x8, #2608]
	adrp	x8, #4284416
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4284416
	ldr	x1, [x8, #3432]  // sel ownStickers
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4284416
	ldr	x1, [x8, #3440]  // sel setItems:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4284416
	ldr	x1, [x8, #3752]  // sel setOnDone:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #4284416
	ldr	x1, [x8, #3760]  // sel setModalPresentationStyle:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4284416
	ldr	x1, [x8, #3768]  // sel sheetPresentationController
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x24, #4308992
	ldr	x0, [x24, #2760]
	adrp	x8, #4284416
	ldr	x1, [x8, #3776]  // sel mediumDetent
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #8]
	ldr	x0, [x24, #2760]
	adrp	x8, #4284416
	ldr	x1, [x8, #3784]  // sel largeDetent
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #16]
	adrp	x8, #4308992
	ldr	x0, [x8, #2592]
	adrp	x8, #4284416
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4284416
	ldr	x1, [x8, #3792]  // sel setDetents:
	mov	x0, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4284416
	ldr	x1, [x8, #3800]  // sel setPrefersGrabberVisible:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4284416
	ldr	x1, [x8, #3808]  // sel setPreferredCornerRadius:
	mov	x8, #4629700416936869888
	fmov	d0, x8
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x25, #4284416
	ldr	x24, [x25, #3816]  // sel presentedViewController
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x22, x21
	cbz	x23, Lc33c
	ldr	x23, [x25, #3816]
	mov	x22, x21
Lc2f4:
	mov	x25, x22
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	mov	x24, x23
	cbnz	x25, Lc2f4
Lc33c:
	adrp	x8, #4284416
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x22
	mov	x2, x20
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3932160
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc3ac
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret
Lc3ac:
	bl	imp___stack_chk_fail

// @function c3b0   
sub_c3b0:
	sub	sp, sp, #160
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x0
	ldr	x2, [x0, #32]
	cbz	x2, Lc470
	adrp	x8, #4308992
	ldr	x0, [x8, #2664]
	adrp	x8, #4284416
	ldr	x1, [x8, #3840]  // sel imageWithContentsOfFile:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, Lc474
	adrp	x8, #3932160
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	adrp	x8, #2441216
	ldr	d0, [x8, #1600]
	str	d0, [sp, #64]
	adr	x8, #264
	nop
	adrp	x9, #3932160
	add	x9, x9, #2416
	stp	x8, x9, [sp, #72]
	add	x8, sp, #56
	add	x22, x8, #32
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [sp, #88]
	ldr	x0, [x20, #40]
	bl	imp_objc_retain
	str	x0, [sp, #96]
	ldr	x0, [x20, #48]
	bl	imp_objc_retain
	str	x0, [sp, #104]
	adrp	x0, #3932160
	ldr	x0, [x0, #808]
	add	x1, sp, #56
	bl	imp_dispatch_async
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	b	Lc4ec
Lc470:
	mov	x19, #0
Lc474:
	ldr	x21, [x20, #56]
	adrp	x8, #3932160
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2441216
	ldr	d0, [x8, #1600]
	adr	x8, #740
	nop
	adrp	x9, #3932160
	add	x9, x9, #2464
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #32
	ldr	x0, [x20, #40]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	ldr	x0, [x20, #48]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	mov	x2, sp
	mov	x0, x21
	mov	x1, #0
	bl	sub_c5c0
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
Lc4ec:
	bl	imp_objc_release
	ldr	x0, [x22]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	add	sp, sp, #160
	ret

// @function c514   
sub_c514:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4333568
	ldr	x0, [x8, #664]
	ldp	x2, x3, [x19, #32]
	adrp	x8, #4284416
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	bl	imp_objc_msgSend
	ldr	x0, [x19, #48]
	ldr	x1, [x19, #32]
	ldr	x2, [x0, #16]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function c554   
sub_c554:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	add	x0, x20, #48
	ldr	x1, [x19, #48]
	mov	w2, #7
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function c590   
sub_c590:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #48]
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function c5c0   
sub_c5c0:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x2
	mov	x22, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4284416
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, x22
	b.ls	Lc71c
	adrp	x8, #4308992
	ldr	x21, [x8, #2792]
	adrp	x8, #4284416
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4284416
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x21, Lc730
	adrp	x8, #4308992
	ldr	x0, [x8, #2800]
	adrp	x8, #4284416
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3932160
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2441216
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #540
	nop
	adrp	x9, #3932160
	add	x9, x9, #2608
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	str	x22, [sp, #56]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x8, #4284416
	ldr	x1, [x8, #3976]  // sel dataTaskWithURL:completionHandler:
	add	x3, sp, #8
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4284416
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	b	Lc740
Lc71c:
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	x1, #0
	blr	x8
	b	Lc748
Lc730:
	add	x1, x22, #1
	mov	x0, x19
	mov	x2, x20
	bl	sub_c5c0
Lc740:
	mov	x0, x21
	bl	imp_objc_release
Lc748:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret

// @function c770   
sub_c770:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, Lc814
	adrp	x8, #4333568
	ldr	x0, [x8, #664]
	ldr	x3, [x20, #32]
	adrp	x8, #4284416
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x8, [x20, #40]
	cbz	x8, Lc814
	mov	x0, x19
	bl	imp_UIImagePNGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4284416
	ldr	x22, [x8, #2944]  // sel length
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, Lc80c
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	lsr	x8, x0, #21
	cbnz	x8, Lc80c
	ldr	x2, [x20, #40]
	adrp	x8, #4284416
	ldr	x1, [x8, #3848]  // sel writeToFile:atomically:
	mov	x0, x21
	mov	w3, #1
	bl	imp_objc_msgSend
Lc80c:
	mov	x0, x21
	bl	imp_objc_release
Lc814:
	ldr	x0, [x20, #48]
	ldr	x8, [x0, #16]
	mov	x1, x19
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function c838   
sub_c838:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	add	x0, x20, #48
	ldr	x1, [x19, #48]
	mov	w2, #7
	bl	imp__Block_object_assign
	ldr	x0, [x19, #56]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_retain

// @function c87c   
sub_c87c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #56]
	bl	imp_objc_release
	ldr	x0, [x19, #48]
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function c8b4   
sub_c8b4:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4308992
	ldr	x0, [x8, #2808]
	adrp	x8, #4284416
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4284416
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, Lc934
	adrp	x8, #4284416
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #400
	cset	w23, lt
	b	Lc938
Lc934:
	mov	w23, #1
Lc938:
	adrp	x8, #4284416
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x22, #0
	cbz	w23, Lc9e8
	cbz	x0, Lc9e8
	adrp	x8, #4308992
	ldr	x0, [x8, #2664]
	adrp	x8, #4284416
	ldr	x1, [x8, #3968]  // sel imageWithData:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Lc9e8
	adrp	x8, #3932160
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2441216
	ldr	d0, [x8, #1600]
	adr	x8, #152
	nop
	str	d0, [sp, #8]
	adrp	x9, #3932160
	add	x9, x9, #2560
	stp	x8, x9, [sp, #16]
	ldr	x0, [x21, #40]
	bl	imp_objc_retain
	stp	x0, x22, [sp, #32]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #3932160
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	b	Lc9fc
Lc9e8:
	ldp	x2, x8, [x21, #40]
	add	x1, x8, #1
	ldr	x0, [x21, #32]
	bl	sub_c5c0
	mov	x0, x22
Lc9fc:
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function ca28   
sub_ca28:
	ldp	x8, x1, [x0, #32]
	ldr	x2, [x8, #16]
	mov	x0, x8
	br	x2

// @function ca38   
sub_ca38:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	add	x0, x0, #32
	ldr	x1, [x1, #32]
	mov	w2, #7
	bl	imp__Block_object_assign
	ldr	x0, [x19, #40]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_retain

// @function ca68   
sub_ca68:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function ca90   
sub_ca90:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	add	x0, x20, #40
	ldr	x1, [x19, #40]
	mov	w2, #7
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function f208   
sub_f208:
	mov	x4, x2
	mov	x3, x1
	mov	x2, x0
	adrp	x8, #4296704
	ldr	x0, [x8, #2816]
	adrp	x8, #4276224
	ldr	x1, [x8, #280]  // sel showFrom:selected:onPick:
	b	imp_objc_msgSend

// @function f228   
sub_f228:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4321280
	ldrb	w8, [x8, #672]
	adrp	x20, #4333568
	cmp	w8, #1
	b.ne	Lf26c
	adrp	x8, #4321280
	add	x8, x8, #673
	ldr	x9, [x20, #680]
	add	x1, x8, x9
	mov	w8, #12288
	sub	x2, x8, x9
	mov	x0, x19
	bl	imp_write
Lf26c:
	ldr	x2, [x20, #680]
	adrp	x1, #4321280
	add	x1, x1, #673
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_write

// @function f2c8   
sub_f2c8:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #3334144
	add	x0, x0, #3565
	adrp	x1, #3334144
	add	x1, x1, #3583
	bl	imp_os_log_create
	adrp	x9, #4333568
	ldr	x8, [x9, #688]
	str	x0, [x9, #688]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function f33c   
sub_f33c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4296704
	ldr	x0, [x8, #2784]
	adrp	x8, #4276224
	ldr	x1, [x8, #288]  // sel arrayWithCapacity:
	mov	w2, #500
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4333568
	ldr	x8, [x9, #704]
	str	x0, [x9, #704]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function f3bc   
sub_f3bc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4296704
	ldr	x0, [x8, #2864]
	adrp	x8, #4272128
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x19, #4333568
	ldr	x8, [x19, #720]
	str	x0, [x19, #720]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #720]
	adrp	x8, #4276224
	ldr	x1, [x8, #296]  // sel setDateFormat:
	adrp	x2, #4018176  // str "HH:mm:ss.SSS"
	add	x2, x2, #960
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function f6c4   
sub_f6c4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	add	x8, x1, x0
	mov	x9, #-12287
	add	x8, x8, x9
	lsr	x9, x1, #12
	cmp	x9, #2
	mov	w9, #12287
	csel	x23, x9, x1, hi
	csel	x19, x8, x0, hi
	adrp	x22, #4333568
	ldr	x8, [x22, #680]
	mov	w9, #12288
	sub	x9, x9, x8
	cmp	x23, x9
	csel	x20, x23, x9, lo
	adrp	x21, #4321280
	add	x21, x21, #673
	add	x0, x21, x8
	mov	x1, x19
	mov	x2, x20
	bl	imp_memcpy
	add	x1, x19, x20
	sub	x2, x23, x20
	mov	x0, x21
	mov	w3, #12288
	bl	imp___memcpy_chk
	ldr	x8, [x22, #680]
	add	x8, x8, x23
	cmp	x8, #3, lsl #12
	b.lo	Lf758
	adrp	x9, #4321280
	mov	w10, #1
	strb	w10, [x9, #672]
Lf758:
	mov	x9, #-6148914691236517206
	movk	x9, #43691
	umulh	x9, x8, x9
	lsr	x9, x9, #13
	mov	w10, #12288
	msub	x8, x9, x10, x8
	str	x8, [x22, #680]
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function f88c   
sub_f88c:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x24, x0
	bl	sub_fb20
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4272128
	ldr	x22, [x8, #3520]  // sel count
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, Lfabc
	adrp	x8, #4296704
	ldr	x0, [x8, #2880]
	adrp	x8, #4276224
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x24, Lfac4
	cbz	x0, Lfac4
	adrp	x8, #4272128
	ldr	x23, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #4276224
	ldr	x8, [x8, #392]  // sel stringWithContentsOfFile:encoding:error:
	str	x8, [sp, #56]
	adrp	x8, #4276224
	ldr	x9, [x8, #400]  // sel dataWithContentsOfFile:
	nop
	ldr	x8, [x8, #408]
	stp	x8, x9, [sp, #16]
	adrp	x8, #4272128
	adrp	x9, #4276224
	adrp	x10, #4276224
	ldr	x25, [x8, #2944]
	mov	w20, #1
	ldr	x11, [x9, #416]
	ldr	x8, [x10, #424]
	stp	x8, x11, [sp, #32]
Lf950:
	sub	x26, x20, #1
	adrp	x8, #4296704
	ldr	x21, [x8, #2632]
	mov	x0, x19
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	ldr	x1, [sp, #56]
	mov	x2, x27
	mov	w3, #4
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	cbnz	x28, Lfa24
	adrp	x8, #4296704
	ldr	x21, [x8, #2888]
	mov	x0, x19
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	ldr	x1, [sp, #24]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	bl	imp_objc_release
	cbz	x21, Lfa18
	adrp	x8, #4296704
	ldr	x0, [x8, #2632]
	bl	imp_objc_alloc
	ldr	x1, [sp, #16]
	mov	x2, x21
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x28, x0
	b	Lfa1c
Lfa18:
	mov	x28, #0
Lfa1c:
	mov	x0, x21
	bl	imp_objc_release
Lfa24:
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, Lfa8c
	mov	x0, x19
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stp	x0, x28, [sp]
	ldr	x0, [sp, #48]
	ldr	x1, [sp, #32]
	adrp	x2, #4018176  // str "== %@ ==\n%@\n"
	add	x2, x2, #1056
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
Lfa8c:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x20, x24
	b.hs	Lfacc
	add	x8, x20, #1
	cmp	x20, x0
	mov	x20, x8
	b.lo	Lf950
	b	Lfacc
Lfabc:
	mov	x20, #0
	b	Lfaf4
Lfac4:
	adrp	x8, #4272128
	ldr	x25, [x8, #2944]  // sel length
Lfacc:
	ldr	x21, [sp, #48]
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x21, eq
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
Lfaf4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	b	imp_objc_autoreleaseReturnValue

// @function fb20   
sub_fb20:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #3919872
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	sub_1041c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #24]
	cbz	x0, Lfbb0
	adrp	x8, #4296704
	ldr	x0, [x8, #2776]
	adrp	x8, #4272128
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4276224
	ldr	x1, [x8, #512]  // sel contentsOfDirectoryAtPath:error:
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
Lfbb0:
	adrp	x8, #4296704
	ldr	x0, [x8, #2784]
	adrp	x8, #4272128
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #4272128
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfd04
	mov	x23, x0
	ldr	x8, [sp, #48]
	ldr	x26, [x8]
	adrp	x24, #4018176  // str "crash-"
	add	x24, x24, #1280
Lfc1c:
	mov	x25, #0
	adrp	x8, #4276224
	ldr	x27, [x8, #520]  // sel hasPrefix:
	nop
	ldr	x28, [x8, #528]
	adrp	x8, #4272128
	ldr	x22, [x8, #3856]  // sel stringByAppendingPathComponent:
	nop
	ldr	x19, [x8, #3936]
Lfc40:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	Lfc58
	mov	x0, x21
	bl	imp_objc_enumerationMutation
Lfc58:
	ldr	x8, [sp, #40]
	ldr	x20, [x8, x25, lsl #3]
	mov	x0, x20
	mov	x1, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lfc8c
	mov	x0, x20
	mov	x1, x27
	adrp	x2, #4018176  // str "hang-"
	add	x2, x2, #1312
	bl	imp_objc_msgSend
	cbz	w0, Lfcd8
Lfc8c:
	mov	x0, x20
	mov	x1, x28
	adrp	x2, #4018176  // str ".txt"
	add	x2, x2, #1344
	bl	imp_objc_msgSend
	cbz	w0, Lfcd8
	ldr	x0, [sp, #24]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #16]
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
Lfcd8:
	add	x25, x25, #1
	cmp	x25, x23
	b.lo	Lfc40
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x21
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, Lfc1c
Lfd04:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4276224
	ldr	x1, [x8, #560]  // sel sortUsingComparator:
	adrp	x2, #3919872
	add	x2, x2, #2816
	ldr	x19, [sp, #16]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3919872
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lfd74
	mov	x0, x19
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
Lfd74:
	bl	imp___stack_chk_fail

// @function fd78   
sub_fd78:
	sub	sp, sp, #256
	stp	x28, x27, [sp, #160]
	stp	x26, x25, [sp, #176]
	stp	x24, x23, [sp, #192]
	stp	x22, x21, [sp, #208]
	stp	x20, x19, [sp, #224]
	stp	x29, x30, [sp, #240]
	add	x29, sp, #240
	adrp	x8, #3919872
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	sub_3df60
	tbnz	w0, #0, L103e0
	bl	imp_objc_autoreleasePoolPush
	mov	x20, x0
	bl	sub_1041c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L100e8
	str	x20, [sp, #64]
	adrp	x27, #4296704
	ldr	x0, [x27, #2776]
	adrp	x8, #4272128
	ldr	x25, [x8, #3864]  // sel defaultManager
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4272128
	ldr	x1, [x8, #3872]  // sel createDirectoryAtPath:withIntermediateDirectories:attributes:error:
	mov	x2, x19
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	adrp	x8, #4276224
	ldr	x1, [x8, #432]  // sel fileSystemRepresentation
	str	x0, [sp, #56]
	bl	imp_objc_msgSend
	mov	x1, x0
	adrp	x0, #4333568
	add	x0, x0, #736
	mov	w2, #900
	mov	w3, #900
	bl	imp___strlcpy_chk
	bl	sub_fb20
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x23, #4272128
	ldr	x22, [x23, #3520]  // sel count
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #6
	b.lo	Lfef8
	adrp	x8, #4272128
	ldr	x19, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #4276224
	ldr	x20, [x8, #440]  // sel removeItemAtPath:error:
	ldr	x22, [x23, #3520]
	mov	w23, #5
Lfe88:
	ldr	x0, [x27, #2776]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	mov	x1, x20
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	add	x23, x23, #1
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.lo	Lfe88
Lfef8:
	movi	v0.16b, #0
	str	q0, [sp, #128]
	stur	q0, [sp, #113]
	stur	q0, [sp, #97]
	stur	q0, [sp, #81]
	mov	w8, #63
	strb	w8, [sp, #80]
	mov	w8, #64
	str	x8, [sp, #72]
	adrp	x0, #3334144
	add	x0, x0, #3621
	add	x26, sp, #80
	add	x1, sp, #80
	add	x2, sp, #72
	mov	x3, #0
	mov	x4, #0
	bl	imp_sysctlbyname
	adrp	x8, #4296704
	ldr	x0, [x8, #2624]
	adrp	x8, #4272128
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4276224
	ldr	x1, [x8, #448]  // sel infoDictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4296704
	ldr	x20, [x8, #2632]
	adrp	x8, #4276224
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #4018176  // str "CFBundleShortVersionString"
	add	x2, x2, #1120
	str	x23, [sp, #48]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4018176  // str "?"
	add	x8, x8, #1152
	cmp	x0, #0
	csel	x28, x8, x0, eq
	adrp	x8, #4296704
	ldr	x0, [x8, #2896]
	adrp	x8, #4276224
	ldr	x1, [x8, #464]  // sel processInfo
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4276224
	ldr	x1, [x8, #472]  // sel operatingSystemVersionString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4276224
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x0, x26, [sp, #24]
	mov	w8, #176
	adrp	x9, #4009984  // str "2.1.67"
	add	x9, x9, #4064
	stp	x8, x28, [sp, #8]
	str	x9, [sp]
	adrp	x2, #4014080  // str "SkyTok %@ (%d) \u00b7 TikTok %@ \u00b7 iOS %@ \u00b7 %s\n"
	add	x2, x2, #1088
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	adrp	x8, #4272128
	ldr	x1, [x8, #360]  // sel UTF8String
	bl	imp_objc_msgSend
	adrp	x8, #3330048
	add	x8, x8, #3661
	cmp	x0, #0
	csel	x1, x8, x0, eq
	adrp	x0, #4329472
	add	x0, x0, #1636
	mov	w2, #300
	mov	w3, #300
	bl	imp___strlcpy_chk
	adrp	x8, #4268032
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L1012c
	ldr	x0, [x27, #2776]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4272128
	ldr	x1, [x8, #480]  // sel attributesOfItemAtPath:error:
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	b	L10130
L100e8:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3915776
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10418
	mov	x0, x20
	ldp	x29, x30, [sp, #240]
	ldp	x20, x19, [sp, #224]
	ldp	x22, x21, [sp, #208]
	ldp	x24, x23, [sp, #192]
	ldp	x26, x25, [sp, #176]
	ldp	x28, x27, [sp, #160]
	add	sp, sp, #256
	b	imp_objc_autoreleasePoolPop
L1012c:
	mov	x25, #0
L10130:
	adrp	x8, #4272128
	ldr	x1, [x8, #488]  // sel fileModificationDate
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4292608
	ldr	x0, [x8, #2904]
	adrp	x8, #4272128
	ldr	x19, [x8, #496]  // sel standardUserDefaults
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #4014080  // str "cld.crash.seen"
	add	x2, x2, #1184
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x27, L10330
	adrp	x8, #4292608
	ldr	x0, [x8, #2872]
	adrp	x8, #4268032
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x28
	bl	imp_objc_msgSend
	cbz	w0, L101e4
	adrp	x8, #4272128
	ldr	x1, [x8, #504]  // sel compare:
	mov	x0, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L10330
L101e4:
	str	x23, [sp, #40]
	adrp	x8, #4292608
	ldr	x0, [x8, #2632]
	adrp	x8, #4272128
	ldr	x1, [x8, #392]  // sel stringWithContentsOfFile:encoding:error:
	mov	x2, x26
	mov	w3, #4
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #3552]  // sel componentsSeparatedByString:
	adrp	x2, #4014080  // str "\n"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4292608
	ldr	x24, [x8, #2560]
	adrp	x8, #4272128
	ldr	x1, [x8, #416]  // sel lastPathComponent
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ls	L102bc
	adrp	x8, #4268032
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #2712]  // sel log:
	stp	x23, x0, [sp]
	adrp	x2, #4014080  // str "crash: the last run ended in a crash (%@): %@"
	add	x2, x2, #1216
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	L102e0
L102bc:
	adrp	x8, #4268032
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x8, #4014080  // str "?"
	add	x8, x8, #1152
	stp	x23, x8, [sp]
	adrp	x2, #4014080  // str "crash: the last run ended in a crash (%@): %@"
	add	x2, x2, #1216
	mov	x0, x24
	bl	imp_objc_msgSend
L102e0:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4292608
	ldr	x0, [x8, #2904]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #4014080  // str "cld.crash.seen"
	add	x3, x3, #1184
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x23, [sp, #40]
L10330:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_autoreleasePoolPop
	adrp	x19, #4329472
	ldr	x8, [x19, #1944]
	cbnz	x8, L103ac
	mov	w0, #65536
	bl	imp_malloc
	str	x0, [x19, #1944]
	cbz	x0, L103ac
	mov	w8, #65536
	stp	x0, x8, [sp, #80]
	str	wzr, [sp, #96]
	add	x0, sp, #80
	mov	x1, #0
	bl	imp_sigaltstack
L103ac:
	mov	w0, #0
	bl	sub_104b0
	bl	sub_10570
	mov	x0, #0
	mov	x1, #48128
	movk	x1, #26016, lsl #16
	movk	x1, #1, lsl #32
	bl	imp_dispatch_time
	adrp	x1, #3915776
	ldr	x1, [x1, #808]
	adrp	x2, #3915776
	add	x2, x2, #2752
	bl	imp_dispatch_after
L103e0:
	ldur	x8, [x29, #-96]
	adrp	x9, #3915776
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10418
	ldp	x29, x30, [sp, #240]
	ldp	x20, x19, [sp, #224]
	ldp	x22, x21, [sp, #208]
	ldp	x24, x23, [sp, #192]
	ldp	x26, x25, [sp, #176]
	ldp	x28, x27, [sp, #160]
	add	sp, sp, #256
	ret
L10418:
	bl	imp___stack_chk_fail
