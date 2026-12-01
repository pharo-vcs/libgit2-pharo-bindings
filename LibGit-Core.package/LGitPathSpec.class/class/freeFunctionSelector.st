libgit - finalization
freeFunctionSelector
	"A path spec is a git_pathspec, not a git_object: git_object_free would corrupt it and leak it."

	^ #pathspec_free: