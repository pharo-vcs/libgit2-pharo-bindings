tests
testBlameIsRegisteredForRelease

	| blame |
	blame := LGitBlame of: self repository on: self file.

	self assert: (self isRegisteredForRelease: blame)