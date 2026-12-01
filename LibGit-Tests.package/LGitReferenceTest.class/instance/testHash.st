tests
testHash

	| direct equalDirect |
	direct := repository head.
	equalDirect := repository head.

	self assert: direct hash equals: equalDirect hash.
	self assert: (Set with: direct with: equalDirect) size equals: 1