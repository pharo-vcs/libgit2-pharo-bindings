resources
libSSH2LibraryName
	OSPlatform current isMacOSX ifTrue: [ ^ FFIMacLibraryFinder findAnyLibrary: #( 'libssh2.1.0.1.dylib' 'libssh2.1.dylib' 'libssh2.dylib' ) ].
	OSPlatform current isUnix ifTrue: [ ^ 'libssh2.so.1' ].
	OSPlatform current isWindows ifTrue: [ ^ FFIWindowsLibraryFinder findAnyLibrary: #( 'libssh2-1-10-0-1.dll' 'libssh2-1.dll' ) ].
	
	self error: 'Platform not supported'