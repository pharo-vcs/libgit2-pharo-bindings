configuration
serverTimeout
	"Answer the time in milliseconds after which an operation fails when the server is silent. 0 is the default of the system."

	^ self valueOfOption: LGitLibgit2OptTypeEnum git_opt_get_server_timeout