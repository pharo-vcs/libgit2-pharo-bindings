tests
testMergeIndexHasNoOwner
	"libgit2 frees an index only when it has no owner, so the index of a merge must have none."

	| repo head index |
	repo := self newRepo state4WithCommit.
	self commitUniqueContentIn: repo.
	head := repo head resolve object.

	index := head merge: head parents first.

	self assert: index owner isNull