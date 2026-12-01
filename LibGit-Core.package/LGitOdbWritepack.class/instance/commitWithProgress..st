accessing
commitWithProgress: aTransferProgress
	| callout |
	callout := LGitWritepackCommitCallout fromHandle: self prim_commit getHandle.
	self withReturnHandlerDo: [
		callout
			writepack: self
			progress: aTransferProgress ]