tests
testEqualsUninitialized

	| reference head |
	reference := LGitReference of: repository.
	"an uninitialized reference is only equal to itself"
	self assert: reference equals: reference.
	self deny: reference equals: (LGitReference of: repository).

	"an initialized reference and an uninitialized reference are different"
	head := repository head.
	self deny: head equals: reference.
	self deny: reference equals: head