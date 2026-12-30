configuration
serverConnectTimeout
	"Answer the time in milliseconds after which the connection to a server fails. 0 is the default of the system."

	^ self valueOfOption: LGitLibgit2OptTypeEnum git_opt_get_server_connect_timeout