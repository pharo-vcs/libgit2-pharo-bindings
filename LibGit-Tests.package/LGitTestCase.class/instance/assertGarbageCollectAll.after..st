helpers
assertGarbageCollectAll: aClass after: aBlock
	"Instances left by previous tests can still be alive before aBlock runs and be collected during it, so we only check that no instance created by aBlock survives."

	| instancesBefore |
	self garbageCollectAndFinalize.
	instancesBefore := aClass allInstances asIdentitySet.

	aBlock value.

	self garbageCollectAndFinalize.
	self assertEmpty: (aClass allInstances reject: [ :instance | instancesBefore includes: instance ])