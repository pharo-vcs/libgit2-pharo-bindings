libgit - calls
libgit2_opts: anOption value: anInteger
	"Call git_libgit2_opts, which is variadic in libgit2: only the option is a fixed argument."

	^ self ffiCall: #( int git_libgit2_opts #( int anOption #, int anInteger ) ) fixedArgumentCount: 1