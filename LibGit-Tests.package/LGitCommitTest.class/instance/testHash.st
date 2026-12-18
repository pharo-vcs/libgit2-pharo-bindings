tests
testHash

	| repo commit equalCommit |
	repo := self newRepo state4WithCommit.
	commit := repo head resolve object.
	equalCommit := repo head resolve object.

	self assert: commit hash equals: equalCommit hash.
	self assert: (Set with: commit with: equalCommit) size equals: 1