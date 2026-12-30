operations
initializeServerTimeouts
	"By default libgit2 can wait forever for a server, and the image is frozen meanwhile."

	(self isVersionLessThan: #( 1 7 )) ifTrue: [ ^ self ].
	self
		serverConnectTimeout: self defaultServerConnectTimeout;
		serverTimeout: self defaultServerTimeout