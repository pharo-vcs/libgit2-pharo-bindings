running
restoreServerTimeoutsAfter: aBlock

	| library connectTimeout timeout |
	library := LGitLibrary uniqueInstance.
	connectTimeout := library serverConnectTimeout.
	timeout := library serverTimeout.
	aBlock ensure: [
		library
			serverConnectTimeout: connectTimeout;
			serverTimeout: timeout ]