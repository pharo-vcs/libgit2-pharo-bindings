transforming
updateFieldsDesc
	"self new updateFieldsDesc"

	| replacer |
	
	replacer := OCParseTreeRewriter new.
	self uffiTypes keysAndValuesDo: [ :old :new |
		replacer replaceTree: (OCLiteralNode value: old)
			withTree: (OCLiteralNode value: new) ].

	self convertMethod: #fieldsDesc for: class theMetaClass using: replacer