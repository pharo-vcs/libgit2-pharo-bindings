tests
testEntryByNameIsNotRegisteredForRelease
	"The tree owns entries returned by name: freeing them here would be a double free. The registry compares with #= and equal tree entries have the same name, so no other test may use this name."

	| repo tree entry |
	repo := self newRepo state3Opened.
	tree := self treeIn: repo withEntryNamed: 'borrowed_entry'.

	entry := tree entryByName: 'borrowed_entry' ifAbsent: [ nil ].

	self deny: (self isRegisteredForRelease: entry)