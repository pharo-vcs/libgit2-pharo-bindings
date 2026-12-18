tests
testMergeIndexWritesTree

	| repo head index |
	repo := self newRepo state4WithCommit.
	self commitUniqueContentIn: repo.
	head := repo head resolve object.

	"Merging a commit with its parent gives the tree of the commit"
	index := head merge: head parents first.

	self assert: index writeTreeAndReturnOid equals: head tree id