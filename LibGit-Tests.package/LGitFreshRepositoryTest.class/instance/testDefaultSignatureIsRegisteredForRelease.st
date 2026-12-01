tests
testDefaultSignatureIsRegisteredForRelease

	| repo signature |
	repo := self newRepo state2Initialized.
	"A unique name, since the registry compares signatures with #="
	repo config
		username: UUID new asString36;
		email: 'bartman@gotham.com'.

	signature := repo defaultSignature.

	self assert: (self isRegisteredForRelease: signature)