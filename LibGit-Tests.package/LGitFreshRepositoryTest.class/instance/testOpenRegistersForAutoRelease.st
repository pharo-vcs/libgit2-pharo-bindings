tests
testOpenRegistersForAutoRelease
	"A repository dropped without being freed must free its handle when garbage collected, otherwise it keeps its files open, which Windows then refuses to delete."

	| initialized repo |
	initialized := self newRepo state2Initialized.
	initialized free.
	repo := LGitRepository on: initialized repositoryReference.
	repo open.
	[ self assert: (FFIExternalResourceManager uniqueInstance includes: repo) ] ensure: [ repo free ]