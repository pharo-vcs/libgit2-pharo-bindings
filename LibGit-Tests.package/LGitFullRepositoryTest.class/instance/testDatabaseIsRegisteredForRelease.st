tests
testDatabaseIsRegisteredForRelease

	| repo database |
	repo := self newRepo state4WithCommit.

	database := repo database.

	self assert: (self isRegisteredForRelease: database)