tests
testPackHead
	| head |
	repository := self newRepo state4WithCommit.
	repository open.
	repository packHead.
		
	[
		self assert: repository exists.
		self deny: repository isBare.
		self deny: repository isEmpty.
		self assert: repository isInitialized.
		self assert: repository isOpen.
		self assert: repository isProperRepository.

		head := repository head object.
		self assert: head isCommit.
		self assert: head tree isTree.
		self assert: head author name equals: 'Bart Simpson'.
		self assert: head message equals: 'push test'.
		self assert: head tree entries first entries first object contents equals: 'eat my shorts'.
		self deny: head hasParents.
		"only pack directory left"
		self assert: (repository repositoryReference / '.git'/ 'objects') children size equals: 1
	]
		on: Error do: [ :ex | AssertionFailure signal ]	