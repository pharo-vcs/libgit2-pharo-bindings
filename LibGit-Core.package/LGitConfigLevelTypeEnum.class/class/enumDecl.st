enum declaration
enumDecl
	^ #(
		"
		 * System-wide on Windows, for compatibility with portable git.
		 "
		GIT_CONFIG_LEVEL_PROGRAMDATA 1
		"
		 * System-wide configuration file; /etc/gitconfig on Linux systems.
		 "
		GIT_CONFIG_LEVEL_SYSTEM 2
		"
		 * XDG compatible configuration file; typically ~/.config/git/config.
		 "
		GIT_CONFIG_LEVEL_XDG 3
		"
		 * User-specific configuration file (also called Global configuration file); typically ~/.gitconfig.
		 "
		GIT_CONFIG_LEVEL_GLOBAL 4
		"
		 * Repository specific configuration file; $WORK_DIR/.git/config on non-bare repos.
		 "
		GIT_CONFIG_LEVEL_LOCAL 5
	)