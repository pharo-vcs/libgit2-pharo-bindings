preconditions
updateCallMethod: aMethod

	| replacer pragmaNode |
	
	pragmaNode := aMethod parseTree pragmas
		detect: [ :each | each selector = #primitive:module:error: ]
		ifNone: [ ^self ].

	replacer := OCParseTreeRewriter new.

	replacer replaceTree: pragmaNode withTree: OCSequenceNode new. 

	self uffiTypes keysAndValuesDo: [ :old :new |
		replacer replaceTree: (OCLiteralNode value: old)
			withTree: (OCLiteralNode value: new) ].
	
	self convertMethod: aMethod selector for: aMethod modelClass using: replacer
