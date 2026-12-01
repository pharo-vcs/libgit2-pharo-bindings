libgit - calls
writepack: writepack buffer: buffer length: length progress: progress

	^ self
		  callWithArguments: {
			  writepack getHandle.
			  buffer.
			  length.
			  progress getHandle }
		  parameterTypes: {
			  TFBasicType pointer.
			  TFBasicType pointer.
			  TFBasicType sizeT.
			  TFBasicType pointer }
		  returnType: TFBasicType sint