libgit - calls
writepack: writepack

	^ self callWithArguments: { writepack getHandle } parameterTypes: { TFBasicType pointer } returnType: TFBasicType void