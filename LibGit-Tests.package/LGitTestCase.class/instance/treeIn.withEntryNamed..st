helpers
treeIn: aRepository withEntryNamed: aString
	"Answer a new tree holding one blob, whose entry name and content are both the given string."

	| blob builder |
	blob := LGitBlob of: aRepository fromString: aString.
	builder := LGitTreeBuilder of: aRepository.
	builder
		createNew;
		addEntry: blob filename: aString.
	"Creating the blob registered it. Once freed, it equals no blob that a test reads back from the tree."
	blob free.
	^ builder newTree