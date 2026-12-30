tests
testInitializeServerTimeouts

	| library |
	self skipWithoutServerTimeouts.
	library := LGitLibrary uniqueInstance.
	self restoreServerTimeoutsAfter: [
		library
			serverConnectTimeout: 0;
			serverTimeout: 0;
			initializeServerTimeouts.
		self assert: library serverConnectTimeout equals: library defaultServerConnectTimeout.
		self assert: library serverTimeout equals: library defaultServerTimeout ]