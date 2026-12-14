// @function 18a810 CLDStreakContactEntry -uid @16@0:8
CLDStreakContactEntry_uid_18a810:
	mov	w2, #16
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18a81c CLDStreakContactEntry -setUid: v24@0:8@16
CLDStreakContactEntry_setUid__18a81c:
	mov	w3, #16
	b	imp_objc_setProperty_nonatomic_copy

// @function 18a824 CLDStreakContactEntry -secUID @16@0:8
CLDStreakContactEntry_secUID_18a824:
	mov	w2, #24
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18a830 CLDStreakContactEntry -setSecUID: v24@0:8@16
CLDStreakContactEntry_setSecUID__18a830:
	mov	w3, #24
	b	imp_objc_setProperty_nonatomic_copy

// @function 18a838 CLDStreakContactEntry -conversationID @16@0:8
CLDStreakContactEntry_conversationID_18a838:
	mov	w2, #32
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18a844 CLDStreakContactEntry -setConversationID: v24@0:8@16
CLDStreakContactEntry_setConversationID__18a844:
	mov	w3, #32
	b	imp_objc_setProperty_nonatomic_copy

// @function 18a84c CLDStreakContactEntry -nickname @16@0:8
CLDStreakContactEntry_nickname_18a84c:
	mov	w2, #40
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18a858 CLDStreakContactEntry -setNickname: v24@0:8@16
CLDStreakContactEntry_setNickname__18a858:
	mov	w3, #40
	b	imp_objc_setProperty_nonatomic_copy

// @function 18a860 CLDStreakContactEntry -username @16@0:8
CLDStreakContactEntry_username_18a860:
	mov	w2, #48
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18a86c CLDStreakContactEntry -setUsername: v24@0:8@16
CLDStreakContactEntry_setUsername__18a86c:
	mov	w3, #48
	b	imp_objc_setProperty_nonatomic_copy

// @function 18a874 CLDStreakContactEntry -avatarURL @16@0:8
CLDStreakContactEntry_avatarURL_18a874:
	mov	w2, #56
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18a880 CLDStreakContactEntry -setAvatarURL: v24@0:8@16
CLDStreakContactEntry_setAvatarURL__18a880:
	mov	w3, #56
	b	imp_objc_setProperty_nonatomic_copy

// @function 18a8c0 CLDStreakContactEntry -setActiveStartTime: v24@0:8d16
CLDStreakContactEntry_setActiveStartTime__18a8c0:
	str	d0, [x0, #72]
	ret

// @function 18a8d0 CLDStreakContactEntry -setEndAtTime: v24@0:8d16
CLDStreakContactEntry_setEndAtTime__18a8d0:
	str	d0, [x0, #80]
	ret

// @function 18a8e0 CLDStreakContactEntry -setRemindAtTime: v24@0:8d16
CLDStreakContactEntry_setRemindAtTime__18a8e0:
	str	d0, [x0, #88]
	ret

// @function 18a8f0 CLDStreakContactEntry -setSelfTimestamp: v24@0:8d16
CLDStreakContactEntry_setSelfTimestamp__18a8f0:
	str	d0, [x0, #96]
	ret

// @function 18a900 CLDStreakContactEntry -setPeerTimestamp: v24@0:8d16
CLDStreakContactEntry_setPeerTimestamp__18a900:
	str	d0, [x0, #104]
	ret

// @function 18a910 CLDStreakContactEntry -setLastRefreshTime: v24@0:8d16
CLDStreakContactEntry_setLastRefreshTime__18a910:
	str	d0, [x0, #112]
	ret

// @function 18a918 CLDStreakContactEntry -streakWindowKey @16@0:8
CLDStreakContactEntry_streakWindowKey_18a918:
	mov	w2, #120
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18a924 CLDStreakContactEntry -setStreakWindowKey: v24@0:8@16
CLDStreakContactEntry_setStreakWindowKey__18a924:
	mov	w3, #120
	b	imp_objc_setProperty_nonatomic_copy

// @function 18a97c CLDStreakContactEntry -statusTitle @16@0:8
CLDStreakContactEntry_statusTitle_18a97c:
	mov	w2, #136
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18a988 CLDStreakContactEntry -setStatusTitle: v24@0:8@16
CLDStreakContactEntry_setStatusTitle__18a988:
	mov	w3, #136
	b	imp_objc_setProperty_nonatomic_copy

// @function 18a990 CLDStreakContactEntry -statusDetail @16@0:8
CLDStreakContactEntry_statusDetail_18a990:
	mov	w2, #144
	mov	w3, #0
	b	imp_objc_getProperty

// @function 18a99c CLDStreakContactEntry -setStatusDetail: v24@0:8@16
CLDStreakContactEntry_setStatusDetail__18a99c:
	mov	w3, #144
	b	imp_objc_setProperty_nonatomic_copy

// @function 18a9a4 CLDStreakContactEntry -.cxx_destruct v16@0:8
CLDStreakContactEntry__cxx_destruct_18a9a4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #144
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #136
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #120
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #56
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #48
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #40
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #32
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
