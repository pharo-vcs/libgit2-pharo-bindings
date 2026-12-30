tests
testFetchGivesUpWhenTheServerDoesNotAnswer
	"The system accepts the connection of a listening socket, and nobody reads what libgit2 sends."

	| server repository remote |
	self skipWithoutServerTimeouts.
	LGitTestRepository tearDown.
	server := Socket newTCP.
	[
		server listenOn: 0 backlogSize: 1 interface: NetNameResolver loopBackAddress.
		repository := LGitTestRepository state2Initialized.
		remote := LGitRemote of: repository named: 'silent'.
		remote
			url: 'http://127.0.0.1:' , server localPort asString , '/project.git';
			create.
		self restoreServerTimeoutsAfter: [
			LGitLibrary uniqueInstance serverTimeout: 200.
			self should: [ remote fetch ] raise: LGit_GIT_TIMEOUT ] ] ensure: [
			server destroy.
			repository ifNotNil: [ repository free ].
			LGitTestRepository tearDown ]