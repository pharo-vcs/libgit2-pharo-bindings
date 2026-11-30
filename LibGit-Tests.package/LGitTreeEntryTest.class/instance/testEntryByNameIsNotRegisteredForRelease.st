tests
testEntryByNameIsNotRegisteredForRelease
	"The tree owns entries returned by name: freeing them here would be a double free. The registry compares with #= and equal tree entries have the same name, so no other test may use this name."

	| repo blob builder entry |
	repo := self newRepo state3Opened.
	blob := LGitBlob of: repo fromString: 'borrowed'.
	builder := LGitTreeBuilder of: repo.
	builder
		createNew;
		addEntry: blob filename: 'borrowed_entry'.

	entry := builder newTree entryByName: 'borrowed_entry' ifAbsent: [ nil ].

	self deny: (self isRegisteredForRelease: entry)