tests
testPackCreation

	| packReference |
	repository := self newRepo state4WithCommit.
	packReference := repository repositoryReference / '.git/objects/pack'.
	self assert: packReference entries isEmpty.

	repository createPackForReference: repository head.
	self assert: packReference exists.
	self assert: packReference files size equals: 2.
	#( '.idx' '.pack' ) do: [ :suffix | self assert: (packReference files anySatisfy: [ :theFile | theFile basename endsWith: suffix ]) ]