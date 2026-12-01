tests
testBranchIteratorIsRegisteredForRelease

	| repo iterator |
	repo := self newRepo state4WithCommit.

	iterator := (LGitBranchIterator of: repo)
		            iterate: LGitBranchTypeEnum git_branch_local;
		            yourself.

	self assert: (self isRegisteredForRelease: iterator)