tests
testInitializeStructuresRecomputesNestedStructureSizes

	| lib expectedCallbacksClass expectedSize staleSize |
	lib := LGitLibrary uniqueInstance.
	expectedCallbacksClass := lib remoteCallbacksStructureClass.
	expectedCallbacksClass = LGitRemoteCallbacksV02x ifTrue: [
		self skip: 'Requires libgit2 >= 1.0 to test layout growth from LGitRemoteCallbacksV02x' ].

	[
		Smalltalk environment at: #LGitRemoteCallbacks put: LGitRemoteCallbacksV02x.
		FFIStructure resetAllStructures.
		staleSize := LGitCloneOptions byteSize.

		LGitLibrary classVarNamed: #LastLibgitVersion put: nil.
		lib initializeStructures.

		expectedSize := staleSize + (expectedCallbacksClass byteSize - LGitRemoteCallbacksV02x byteSize).
		self assert: (Smalltalk environment at: #LGitRemoteCallbacks) equals: expectedCallbacksClass.
		self assert: LGitCloneOptions byteSize equals: expectedSize ]
	ensure: [
		LGitLibrary classVarNamed: #LastLibgitVersion put: nil.
		lib initializeStructures ]
