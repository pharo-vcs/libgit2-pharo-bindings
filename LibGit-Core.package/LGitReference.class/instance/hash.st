comparing
hash
	"git_reference_cmp compares the types, then the targets, not the names. A reference that is not ready is only equal to itself."

	self isReady ifFalse: [ ^ self identityHash ].
	^ self isSymbolic ifTrue: [ self symbolicTarget hash ] ifFalse: [ self targetId hash ]