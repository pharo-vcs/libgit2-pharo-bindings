tests
testDiffToOptionsIsRegisteredForRelease

	| repo tree diff |
	repo := self newRepo state4WithCommit.
	tree := repo head object tree.

	diff := tree diffTo: tree options: LGitDiffOptions defaults.

	self assert: (self isRegisteredForRelease: diff)