calling
callWithArguments: arguments parameterTypes: parameterTypes returnType: returnType
	"Call the C function I point to. Callouts are function pointers read from libgit2 structures, not named functions, so they cannot use #ffiCall:."

	| function |
	function := TFExternalFunction fromAddress: self getHandle definition: (TFFunctionDefinition parameterTypes: parameterTypes returnType: returnType).
	^ LGitLibrary uniqueInstance runner invokeFunction: function withArguments: arguments