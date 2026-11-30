tests
testRepoOpeningBeforeInitializationRaisesNotFoundReturnCode
	"Code that caught the return code GIT_ENOTFOUND around open, such as Iceberg's error handling, still catches the error."

	| repo |
	repo := self newRepo state1ExistingReference.

	self should: [ repo open ] raise: LGit_GIT_ENOTFOUND