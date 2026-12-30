libgit - calls
libgit2_opts: anOption writeValueOn: aWriteBackValue
	"Call git_libgit2_opts, which is variadic in libgit2: only the option is a fixed argument."

	^ self ffiCall: #( int git_libgit2_opts #( int anOption #, LGitWriteBackValueInt aWriteBackValue ) ) fixedArgumentCount: 1