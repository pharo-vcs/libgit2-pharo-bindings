operations
writeTreeAndReturnOid

	| oid |
	oid := LGitId externalNew.
	self withReturnHandlerDo: [ 
		self
			index_write_tree_to: oid
			index: self
			repo: self repository ].
		
	^ oid