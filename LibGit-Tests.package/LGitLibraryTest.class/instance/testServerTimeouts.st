tests
testServerTimeouts

	| library |
	self skipWithoutServerTimeouts.
	library := LGitLibrary uniqueInstance.
	self restoreServerTimeoutsAfter: [
		library
			serverConnectTimeout: 1000;
			serverTimeout: 2000.
		self assert: library serverConnectTimeout equals: 1000.
		self assert: library serverTimeout equals: 2000 ]