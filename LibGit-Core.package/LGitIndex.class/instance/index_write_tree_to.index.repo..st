libgit - calls
index_write_tree_to: out index: index repo: repo

	^ self
		  ffiCallSafely: #( LGitReturnCodeEnum git_index_write_tree_to #( LGitId * out , self , LGitRepository repo ) )
		  options: #(  )