tests
testHeadIsRegisteredForRelease

	| head |
	self commitUniqueContentIn: repository.

	head := repository head.

	self assert: (self isRegisteredForRelease: head)