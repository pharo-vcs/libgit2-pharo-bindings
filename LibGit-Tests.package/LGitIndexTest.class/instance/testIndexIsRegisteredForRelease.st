tests
testIndexIsRegisteredForRelease

	| repo index |
	repo := self newRepo state4WithCommit.

	index := repo index.

	self assert: (self isRegisteredForRelease: index)