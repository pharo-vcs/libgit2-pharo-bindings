libgit - calls
reference_symbolic_target: ref

	^ self ffiCallSafely: #( String git_reference_symbolic_target #( self ) ) options: #(  )