operations
signatureWithName: name email: email dateTime: dateTime

	| signaturePointer |
	signaturePointer := ExternalAddress new.
	self withReturnHandlerDo: [
		self
			new_signature: signaturePointer
			name: name
			email: email
			time: dateTime asUnixTime
			offset: dateTime offset asMinutes asInteger ].
	^ self copyAndFreeSignature: signaturePointer