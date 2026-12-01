libgit - finalization
finalizeResourceData: aHandle
	"Signatures created in Pharo also own their name and email strings."

	| name email |
	aHandle isNull ifTrue: [ ^ self ].
	name := aHandle pointerAt: OFFSET_PRIM_NAME.
	email := aHandle pointerAt: OFFSET_PRIM_EMAIL.
	name isNull ifFalse: [ name free ].
	email isNull ifFalse: [ email free ].
	super finalizeResourceData: aHandle