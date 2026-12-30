configuration
serverTimeout: milliseconds
	"Set the time after which an operation fails when the server is silent. A long operation does not fail as long as the server answers. 0 is the default of the system. It needs libgit2 1.7.
	With SSH, the versions of libgit2 before 1.9.3 ignore this time during the start of the session and the authentication."

	^ self libgit2_opts: LGitLibgit2OptTypeEnum git_opt_set_server_timeout value value: milliseconds