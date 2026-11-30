configuration
setGlobalConfigSearchPath: aPath
	"Point libgit2 at aPath, a path list, for global configuration files. Pass nil to reset to the default."

	^ self
		  libgit2_opts: LGitLibgit2OptTypeEnum git_opt_set_search_path value
		  level: LGitConfigLevelTypeEnum git_config_level_global value
		  path: aPath