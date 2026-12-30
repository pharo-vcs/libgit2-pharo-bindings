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
		"
		 * Set the time in milliseconds to connect to a server.
		 "
		GIT_OPT_SET_SERVER_CONNECT_TIMEOUT 39
		"
		 * Get the time in milliseconds to connect to a server.
		 "
		GIT_OPT_GET_SERVER_CONNECT_TIMEOUT 40
		"
		 * Set the time in milliseconds to read from a server and write to it.
		 "
		GIT_OPT_SET_SERVER_TIMEOUT 41
		"
		 * Get the time in milliseconds to read from a server and write to it.
		 "
		GIT_OPT_GET_SERVER_TIMEOUT 42
	)