tests
testHash

	| repo tree equalTree |
	repo := self newRepo state4WithCommit.
	tree := repo head resolve object tree.
	equalTree := repo head resolve object tree.

	self assert: tree hash equals: equalTree hash.
	self assert: (Set with: tree with: equalTree) size equals: 1