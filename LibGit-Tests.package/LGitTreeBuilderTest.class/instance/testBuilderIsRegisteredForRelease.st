tests
testBuilderIsRegisteredForRelease

	builder createNew.

	self assert: (self isRegisteredForRelease: builder)