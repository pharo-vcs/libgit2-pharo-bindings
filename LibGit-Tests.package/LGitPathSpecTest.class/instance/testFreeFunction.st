tests
testFreeFunction
	"A path spec is a git_pathspec, not a git_object. Freeing it with git_object_free corrupted it and leaked it."

	self assert: LGitPathSpec freeFunctionSelector equals: #pathspec_free: