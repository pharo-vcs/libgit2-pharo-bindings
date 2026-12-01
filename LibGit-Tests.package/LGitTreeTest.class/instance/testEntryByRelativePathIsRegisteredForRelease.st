tests
testEntryByRelativePathIsRegisteredForRelease

	| repo name tree entry |
	repo := self newRepo state3Opened.
	name := UUID new asString36.
	tree := self treeIn: repo withEntryNamed: name.

	entry := tree entryByRelativePath: name ifAbsent: [ nil ].

	self assert: (self isRegisteredForRelease: entry)