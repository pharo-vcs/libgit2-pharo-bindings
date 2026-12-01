tests
testIsRegisteredForRelease

	| pathSpec |
	pathSpec := LGitPathSpec withAll: { UUID new asString36 }.

	self assert: (self isRegisteredForRelease: pathSpec)