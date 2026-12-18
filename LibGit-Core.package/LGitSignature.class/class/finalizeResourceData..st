libgit - finalization
finalizeResourceData: aHandle
	"Signatures created in Pharo also own their name and email strings."

	| aName email |
	aHandle isNull ifTrue: [ ^ self ].
	aName := aHandle pointerAt: OFFSET_PRIM_NAME.
	email := aHandle pointerAt: OFFSET_PRIM_EMAIL.
	aName isNull ifFalse: [ aName free ].
	email isNull ifFalse: [ email free ].
	super finalizeResourceData: aHandle