private
copyAndFreeSignature: aSignaturePointer
	"libgit2 allocated this signature. Answer a copy owned by Pharo and free it now, since only libgit2 can free it. Copy the UTF-8 bytes, as #name:email:when: expects."

	| signature |
	signature := LGitSignature fromHandle: aSignaturePointer.
	^ [ LGitSignature name: signature prim_name bytesFromCString asString email: signature prim_email bytesFromCString asString when: signature dateAndTime ] ensure: [
		  LGitSignature signature_free: aSignaturePointer ]