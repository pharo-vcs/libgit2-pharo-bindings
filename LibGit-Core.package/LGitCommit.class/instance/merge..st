operations
merge: anotherCommit

	"Merge two commits, producing a git_index that reflects the result of the merge."
	| index | 
	index := LGitIndex of: self repository.
	self withReturnHandlerDo: [ 
		self merge_result: index commit: anotherCommit options: LGitMergeOptions defaults.
	].
	
	^ index