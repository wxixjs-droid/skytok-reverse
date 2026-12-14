// @function 1c490c CLDKonataView -setSide: v24@0:8d16
CLDKonataView_setSide__1c490c:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #60]
	str	d0, [x0, x8]
	ret

// @function 1c492c CLDKonataView -setSpeed: v24@0:8d16
CLDKonataView_setSpeed__1c492c:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #64]
	str	d0, [x0, x8]
	ret

// @function 1c494c CLDKonataView -setX: v24@0:8d16
CLDKonataView_setX__1c494c:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #68]
	str	d0, [x0, x8]
	ret

// @function 1c496c CLDKonataView -setY: v24@0:8d16
CLDKonataView_setY__1c496c:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #72]
	str	d0, [x0, x8]
	ret

// @function 1c498c CLDKonataView -setVx: v24@0:8d16
CLDKonataView_setVx__1c498c:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #76]
	str	d0, [x0, x8]
	ret

// @function 1c49ac CLDKonataView -setVy: v24@0:8d16
CLDKonataView_setVy__1c49ac:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #80]
	str	d0, [x0, x8]
	ret

// @function 1c49cc CLDKonataView -setQ: v24@0:8d16
CLDKonataView_setQ__1c49cc:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #84]
	str	d0, [x0, x8]
	ret

// @function 1c49ec CLDKonataView -setTilt: v24@0:8d16
CLDKonataView_setTilt__1c49ec:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #88]
	str	d0, [x0, x8]
	ret

// @function 1c4a0c CLDKonataView -setFace: v24@0:8d16
CLDKonataView_setFace__1c4a0c:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #92]
	str	d0, [x0, x8]
	ret

// @function 1c4a2c CLDKonataView -setWq: v24@0:8d16
CLDKonataView_setWq__1c4a2c:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #96]
	str	d0, [x0, x8]
	ret

// @function 1c4a4c CLDKonataView -setWqv: v24@0:8d16
CLDKonataView_setWqv__1c4a4c:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #100]
	str	d0, [x0, x8]
	ret

// @function 1c4a6c CLDKonataView -setHopMin: v24@0:8d16
CLDKonataView_setHopMin__1c4a6c:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #104]
	str	d0, [x0, x8]
	ret

// @function 1c4a8c CLDKonataView -setHopMax: v24@0:8d16
CLDKonataView_setHopMax__1c4a8c:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #108]
	str	d0, [x0, x8]
	ret

// @function 1c4aac CLDKonataView -setRunMin: v24@0:8d16
CLDKonataView_setRunMin__1c4aac:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #112]
	str	d0, [x0, x8]
	ret

// @function 1c4acc CLDKonataView -setRunMax: v24@0:8d16
CLDKonataView_setRunMax__1c4acc:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #116]
	str	d0, [x0, x8]
	ret

// @function 1c4b0c CLDKonataView -setWakeAt: v24@0:8d16
CLDKonataView_setWakeAt__1c4b0c:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #124]
	str	d0, [x0, x8]
	ret

// @function 1c4b1c CLDKonataView -grab {CGPoint=dd}16@0:8
CLDKonataView_grab_1c4b1c:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #128]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ret

// @function 1c4b30 CLDKonataView -setGrab: v32@0:8{CGPoint=dd}16
CLDKonataView_setGrab__1c4b30:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #128]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	ret

// @function 1c4b54 CLDKonataView -setSpin: v24@0:8d16
CLDKonataView_setSpin__1c4b54:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #132]
	str	d0, [x0, x8]
	ret

// @function 1c4b74 CLDKonataView -setLean: v24@0:8d16
CLDKonataView_setLean__1c4b74:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #136]
	str	d0, [x0, x8]
	ret

// @function 1c4b94 CLDKonataView -setGrabAt: v24@0:8d16
CLDKonataView_setGrabAt__1c4b94:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #140]
	str	d0, [x0, x8]
	ret

// @function 1c4bb4 CLDKonataView -setFlipLeft: v24@0:8d16
CLDKonataView_setFlipLeft__1c4bb4:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #144]
	str	d0, [x0, x8]
	ret

// @function 1c4bd4 CLDKonataView -setFlipRate: v24@0:8d16
CLDKonataView_setFlipRate__1c4bd4:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #148]
	str	d0, [x0, x8]
	ret
