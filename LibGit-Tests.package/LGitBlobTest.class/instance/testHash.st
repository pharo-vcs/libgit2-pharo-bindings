tests
testHash

	| repo blob equalBlob |
	repo := self newRepo state4WithCommit.
	blob := repo head resolve object tree entries first entries first object.
	equalBlob := repo head resolve object tree entries first entries first object.

	self assert: blob hash equals: equalBlob hash.
	self assert: (Set with: blob with: equalBlob) size equals: 1.
	"An uninitialized blob is only equal to itself"
	self assert: (LGitBlob of: repo) hash isInteger