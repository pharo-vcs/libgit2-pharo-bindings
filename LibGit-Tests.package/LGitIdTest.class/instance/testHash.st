tests
testHash

	| id equalId |
	id := LGitId fromHexString: 'adaf5af9f52a2cfcf8971e40a136a311e00fff34'.
	equalId := LGitId fromHexString: 'adaf5af9f52a2cfcf8971e40a136a311e00fff34'.

	self assert: id hash equals: equalId hash.
	self assert: (Set with: id with: equalId) size equals: 1