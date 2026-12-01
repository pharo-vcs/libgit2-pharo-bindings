tests
testDiffToIsRegisteredForRelease

	| repo tree diff |
	repo := self newRepo state4WithCommit.
	tree := repo head object tree.

	diff := tree diffTo: tree.

	self assert: (self isRegisteredForRelease: diff)