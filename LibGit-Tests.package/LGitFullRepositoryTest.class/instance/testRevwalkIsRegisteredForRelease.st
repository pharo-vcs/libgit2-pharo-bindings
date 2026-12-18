tests
testRevwalkIsRegisteredForRelease

	| repo walk |
	repo := self newRepo state4WithCommit.

	walk := LGitRevwalk of: repo.

	self assert: (self isRegisteredForRelease: walk)