tests
testObjectIsRegisteredForRelease

	| repo name tree object |
	repo := self newRepo state3Opened.
	name := UUID new asString36.
	tree := self treeIn: repo withEntryNamed: name.

	object := (tree entryByName: name ifAbsent: [ nil ]) object.

	self assert: (self isRegisteredForRelease: object)