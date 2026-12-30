running
skipWithoutServerTimeouts

	(LGitLibrary uniqueInstance isVersionLessThan: #( 1 7 )) ifTrue: [ self skip: 'The time limits of the servers appeared in libgit2 1.7' ]