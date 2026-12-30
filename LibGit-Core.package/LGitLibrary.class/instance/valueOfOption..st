configuration
valueOfOption: anOption

	| value |
	value := LGitWriteBackValueInt new.
	self libgit2_opts: anOption value writeValueOn: value.
	^ value value