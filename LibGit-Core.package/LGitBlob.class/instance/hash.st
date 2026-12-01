comparing
hash
	"Equal objects have the same id. An object that is not ready is only equal to itself."

	self isReady ifFalse: [ ^ self identityHash ].
	^ self id hash