comparing
hash
	"git_tree_entry_cmp compares the names, and whether the entries are trees. An entry that is not ready is only equal to itself."

	self isReady ifFalse: [ ^ self identityHash ].
	^ self filename hash