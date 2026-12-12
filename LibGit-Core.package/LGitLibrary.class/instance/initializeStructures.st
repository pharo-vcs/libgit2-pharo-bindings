operations
initializeStructures

	| currentLibgitVersion |
	Smalltalk environment
		at: #LGitBlameHunk put: self blameHunkStructureClass;
		at: #LGitFetchOptions put: self fetchOptionsStructureClass;
		at: #LGitPushOptions put: self pushOptionsStructureClass;
		at: #LGitRemoteCallbacks put: self remoteCallbacksStructureClass.

	"Reset structure layouts after changing struct aliases,
	only when the libgit2 version changes."
	currentLibgitVersion := self version.
	LastLibgitVersion = currentLibgitVersion ifTrue: [ ^ self ].

	LastLibgitVersion := currentLibgitVersion.
	FFIStructure resetAllStructures
