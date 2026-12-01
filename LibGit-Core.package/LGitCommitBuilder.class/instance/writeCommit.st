operations
writeCommit
	| parentsArray parentsPointer |
	self withReturnHandlerDo: [ 
		self assert: (self parents allSatisfy: #isReady).
		parentsArray := self parents
			ifNotEmpty: [ LGitExternalCommitArray fromCollection: self parents ]
			ifEmpty: [ nil ].
		parentsPointer := parentsArray
			ifNil: [ ExternalAddress null ]
			ifNotNil: [ parentsArray getHandle ].
	"libgit2 copies the parents, so free the array once the commit is created"
	[ self withReturnHandlerDo: [ 
		self
			commit_create: self commitId
			"libgit2 asserts the identity of this repository and the one it retrieves for the tree, so they need to be the same here"
			repo: self tree owner 
			update_ref: self updateReference
			author: self author
			committer: self committer
			message_encoding: self messageEncoding
			message: self message
			tree: self tree
			parent_count: self parents size
			parents: parentsPointer] ] ensure: [ parentsArray ifNotNil: [ parentsArray free ] ] ]