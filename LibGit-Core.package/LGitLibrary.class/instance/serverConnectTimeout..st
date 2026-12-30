configuration
serverConnectTimeout: milliseconds
	"Set the time after which the connection to a server fails. 0 is the default of the system. It needs libgit2 1.7."

	^ self libgit2_opts: LGitLibgit2OptTypeEnum git_opt_set_server_connect_timeout value value: milliseconds