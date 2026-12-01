libgit - calls
writepack: writepack progress: progress

	^ self
		  callWithArguments: {
			  writepack getHandle.
			  progress getHandle }
		  parameterTypes: {
			  TFBasicType pointer.
			  TFBasicType pointer }
		  returnType: TFBasicType sint