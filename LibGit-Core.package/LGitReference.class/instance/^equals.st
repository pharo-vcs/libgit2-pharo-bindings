comparing
= anObject

	^ self == anObject or: [
		  self class == anObject class and: [
			  self isReady and: [ anObject isReady and: [ (self reference_cmp: self ref2: anObject) = LGitReturnCodeEnum git_ok ] ] ] ]