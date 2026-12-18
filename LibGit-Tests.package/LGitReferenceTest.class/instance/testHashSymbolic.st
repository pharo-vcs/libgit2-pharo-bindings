tests
testHashSymbolic

	| symbolic equalSymbolic |
	symbolic := repository lookup: 'HEAD'.
	equalSymbolic := repository lookup: 'HEAD'.

	self assert: symbolic isSymbolic.
	self assert: symbolic hash equals: equalSymbolic hash.
	self assert: (Set with: symbolic with: equalSymbolic) size equals: 1