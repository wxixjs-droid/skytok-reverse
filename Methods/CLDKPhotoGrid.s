// @function 1ceb24 CLDKPhotoGrid -viewDidLoad v16@0:8
CLDKPhotoGrid_viewDidLoad_1ceb24:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #2469888
	ldr	x8, [x8, #1584]
	stp	x0, x8, [sp]
	adrp	x8, #2441216
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2445312
	ldr	x1, [x8, #2504]  // sel title
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L1cebb0
	adrp	x0, #2310144  // str "\u0424\u043e\u0442\u043e \u043a\u043e\u043d\u0430\u0442\u044b"
	add	x0, x0, #992
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1cebb0:
	adrp	x8, #2465792
	ldr	x0, [x8, #2696]
	adrp	x8, #2449408
	ldr	x1, [x8, #2520]  // sel systemBackgroundColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2461696
	ldr	x21, [x8, #1880]  // sel collectionView
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2465792
	ldr	x0, [x8, #3072]
	adrp	x8, #2441216
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #3304]  // sel registerClass:forCellWithReuseIdentifier:
	adrp	x3, #2187264  // str "photo"
	add	x3, x3, #2080
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2465792
	ldr	x0, [x8, #3272]
	bl	imp_objc_alloc
	adrp	x8, #2457600
	ldr	x4, [x8, #2976]  // sel cancel
	adrp	x8, #2445312
	ldr	x1, [x8, #3264]  // sel initWithBarButtonSystemItem:target:action:
	mov	w2, #1
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #3048]  // sel navigationItem
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #3792]  // sel setLeftBarButtonItem:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 1cecdc CLDKPhotoGrid -cancel v16@0:8
CLDKPhotoGrid_cancel_1cecdc:
	adrp	x8, #2445312
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	w2, #1
	mov	x3, #0
	b	imp_objc_msgSend

// @function 1cecf0 CLDKPhotoGrid -collectionView:numberOfItemsInSection: q32@0:8@16q24
CLDKPhotoGrid_collectionView_numberOfItemsInSection__1cecf0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2461696
	ldr	x1, [x8, #3416]  // sel photos
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1ced3c CLDKPhotoGrid -collectionView:cellForItemAtIndexPath: @32@0:8@16@24
CLDKPhotoGrid_collectionView_cellForItemAtIndexPath__1ced3c:
	sub	sp, sp, #144
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x2
	mov	x21, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #3576]  // sel dequeueReusableCellWithReuseIdentifier:forIndexPath:
	adrp	x2, #2187264  // str "photo"
	add	x2, x2, #2080
	mov	x0, x20
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2441216
	ldr	x24, [x8, #2968]  // sel contentView
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #152]  // sel viewWithTag:
	mov	w2, #71
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, L1cede4
	adrp	x8, #2441216
	ldr	x23, [x8, #4000]  // sel setTag:
	b	L1ceeb8
L1cede4:
	adrp	x8, #2465792
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x22, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	adrp	x8, #2441216
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2441216
	ldr	x23, [x8, #4000]  // sel setTag:
	mov	x0, x22
	mov	x1, x23
	mov	w2, #71
	bl	imp_objc_msgSend
	adrp	x8, #2441216
	ldr	x1, [x8, #3024]  // sel setAutoresizingMask:
	mov	x0, x22
	mov	w2, #18
	bl	imp_objc_msgSend
	adrp	x8, #2441216
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	x0, x22
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #2441216
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L1ceeb8:
	adrp	x8, #2441216
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2461696
	ldr	x1, [x8, #3416]  // sel photos
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2441216
	ldr	x25, [x8, #3584]  // sel item
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2469888
	ldr	x0, [x8, #616]
	adrp	x8, #2441216
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2088960
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #595664
	str	d0, [sp, #16]
	adr	x8, #224
	nop
	adrp	x9, #2174976
	add	x9, x9, #2272
	stp	x8, x9, [sp, #24]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	stp	x0, x19, [sp, #40]
	str	x22, [sp, #56]
	adrp	x8, #2461696
	ldr	x24, [x8, #3424]  // sel requestImageForAsset:targetSize:contentMode:options:resultHandler:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	nop
	ldr	d0, #597316
	add	x5, sp, #8
	mov	x0, x23
	mov	x1, x24
	mov	x2, x21
	mov	v1.16b, v0.16b
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x23, [sp, #56]
	mov	x0, x20
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	add	sp, sp, #144
	ret

// @function 1cf0d0 CLDKPhotoGrid -collectionView:didSelectItemAtIndexPath: v32@0:8@16@24
CLDKPhotoGrid_collectionView_didSelectItemAtIndexPath__1cf0d0:
	sub	sp, sp, #208
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x20, x3
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2457600
	ldr	x1, [x8, #3432]  // sel loading
	mov	x0, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1cf50c
	adrp	x8, #2457600
	ldr	x1, [x8, #3440]  // sel setLoading:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2457600
	ldr	x1, [x8, #3448]  // sel videos
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L1cf290
	adrp	x0, #2306048  // str "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0432\u0438\u0434\u0435\u043e\u2026"
	add	x0, x0, #1024
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2465792
	ldr	x0, [x8, #624]
	adrp	x8, #2437120
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2457600
	ldr	x1, [x8, #3456]  // sel setNetworkAccessAllowed:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2457600
	ldr	x1, [x8, #3464]  // sel setDeliveryMode:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	sub	x0, x29, #72
	mov	x1, x22
	bl	imp_objc_initWeak
	adrp	x8, #2465792
	ldr	x0, [x8, #616]
	adrp	x8, #2437120
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2457600
	ldr	x1, [x8, #3416]  // sel photos
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #3584]  // sel item
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2084864
	ldr	x8, [x8, #768]
	str	x8, [sp, #80]
	nop
	ldr	d0, #594944
	str	d0, [sp, #88]
	adr	x8, #808
	nop
	adrp	x9, #2170880
	add	x9, x9, #2320
	stp	x8, x9, [sp, #96]
	add	x8, sp, #80
	add	x24, x8, #32
	sub	x1, x29, #72
	mov	x0, x24
	bl	imp_objc_copyWeak
	adrp	x8, #2457600
	ldr	x1, [x8, #3472]  // sel requestAVAssetForVideo:options:resultHandler:
	add	x4, sp, #80
	mov	x0, x23
	mov	x2, x25
	mov	x3, x21
	bl	imp_objc_msgSend
	b	L1cf4dc
L1cf290:
	adrp	x0, #2306048  // str "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0444\u043e\u0442\u043e\u2026"
	add	x0, x0, #1088
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2457600
	ldr	x1, [x8, #3480]  // sel onImage
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	adrp	x8, #2465792
	ldr	x0, [x8, #632]
	adrp	x8, #2437120
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2457600
	ldr	x1, [x8, #3464]  // sel setDeliveryMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2457600
	ldr	x1, [x8, #3456]  // sel setNetworkAccessAllowed:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2457600
	ldr	x1, [x8, #3488]  // sel setVersion:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	sub	x0, x29, #72
	mov	x1, x22
	cbz	x23, L1cf410
	bl	imp_objc_initWeak
	adrp	x8, #2465792
	ldr	x0, [x8, #616]
	adrp	x8, #2437120
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2457600
	ldr	x1, [x8, #3416]  // sel photos
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #3584]  // sel item
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2084864
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	nop
	ldr	d0, #594560
	str	d0, [sp, #48]
	adr	x8, #944
	nop
	adrp	x9, #2170880
	add	x9, x9, #2368
	stp	x8, x9, [sp, #56]
	add	x8, sp, #40
	add	x24, x8, #32
	sub	x1, x29, #72
	mov	x0, x24
	bl	imp_objc_copyWeak
	adrp	x8, #2457600
	ldr	x1, [x8, #3496]  // sel requestImageDataAndOrientationForAsset:options:resultHandler:
	add	x4, sp, #40
	mov	x0, x23
	mov	x2, x25
	mov	x3, x21
	bl	imp_objc_msgSend
	b	L1cf4dc
L1cf410:
	bl	imp_objc_initWeak
	adrp	x8, #2465792
	ldr	x0, [x8, #616]
	adrp	x8, #2437120
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2457600
	ldr	x1, [x8, #3416]  // sel photos
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #3584]  // sel item
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2084864
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #594352
	str	d0, [sp, #8]
	adr	x8, #1916
	nop
	adrp	x9, #2170880
	add	x9, x9, #2368
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x24, x8, #32
	sub	x1, x29, #72
	mov	x0, x24
	bl	imp_objc_copyWeak
	adrp	x8, #2457600
	ldr	x1, [x8, #3496]  // sel requestImageDataAndOrientationForAsset:options:resultHandler:
	mov	x4, sp
	mov	x0, x23
	mov	x2, x25
	mov	x3, x21
	bl	imp_objc_msgSend
L1cf4dc:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	sub	x0, x29, #72
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_release
L1cf50c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	add	sp, sp, #208
	ret
	b	L1cf540
	b	L1cf540
L1cf540:
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	b	L1cf55c
	b	L1cf558
	b	L1cf558
L1cf558:
	mov	x19, x0
L1cf55c:
	sub	x0, x29, #72
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1d03cc CLDKPhotoGrid -host @16@0:8
CLDKPhotoGrid_host_1d03cc:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2465792
	ldrsw	x8, [x8, #256]
	add	x0, x0, x8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 1d03ec CLDKPhotoGrid -setHost: v24@0:8@16
CLDKPhotoGrid_setHost__1d03ec:
	mov	x1, x2
	adrp	x8, #2465792
	ldrsw	x8, [x8, #256]
	add	x0, x0, x8
	b	imp_objc_storeWeak

// @function 1d043c CLDKPhotoGrid -.cxx_destruct v16@0:8
CLDKPhotoGrid__cxx_destruct_1d043c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2465792
	ldrsw	x8, [x8, #260]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2465792
	ldrsw	x8, [x8, #256]
	add	x0, x19, x8
	bl	imp_objc_destroyWeak
	adrp	x8, #2465792
	ldrsw	x8, [x8, #252]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2465792
	ldrsw	x8, [x8, #244]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
