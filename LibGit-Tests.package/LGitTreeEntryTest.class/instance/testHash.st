tests
testHash

	| repo tree entry equalEntry |
	repo := self newRepo state4WithCommit.
	tree := repo head resolve object tree.
	entry := tree entryByName: 'libgit_tests' ifAbsent: [ nil ].
	equalEntry := tree entryByName: 'libgit_tests' ifAbsent: [ nil ].

	self assert: entry hash equals: equalEntry hash.
	self assert: (Set with: entry with: equalEntry) size equals: 1