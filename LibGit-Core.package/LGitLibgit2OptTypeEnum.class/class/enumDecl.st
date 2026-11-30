enum declaration
enumDecl
	^ #(
		"
		 * Get the search path for a given level of config data.
		 "
		GIT_OPT_GET_SEARCH_PATH 4
		"
		 * Set the search path for a level of config data.
		 "
		GIT_OPT_SET_SEARCH_PATH 5
	)