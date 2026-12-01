tests
testTreeIsRegisteredForRelease

	| repo commit tree |
	repo := self newRepo state4WithCommit.
	self commitUniqueContentIn: repo.
	commit := repo head resolve object.

	tree := commit tree.

	self assert: (self isRegisteredForRelease: tree)