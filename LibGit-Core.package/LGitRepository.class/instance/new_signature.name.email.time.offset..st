libgit - calls
new_signature: out name: name email: email time: time offset: offset

	^ self
		  ffiCallSafely: #( LGitReturnCodeEnum git_signature_new #( void * * out , String name , String email , int64 time , int offset ) )
		  options: #(  )