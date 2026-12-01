operations
defaultSignature

	| signaturePointer signature |
	signaturePointer := ExternalAddress new.
	self withReturnHandlerDo: [ self signature_default: signaturePointer repo: self ].
	"libgit2 allocated this signature. Answer a copy owned by Pharo and free it now, since only libgit2 can free it. Copy the UTF-8 bytes, as #name:email:when: expects."
	signature := LGitSignature fromHandle: signaturePointer.
	^ [ LGitSignature name: signature prim_name bytesFromCString asString email: signature prim_email bytesFromCString asString when: signature dateAndTime ] ensure: [
		  LGitSignature signature_free: signaturePointer ]