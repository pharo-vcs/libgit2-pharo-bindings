operations
database
	| database |
	database := LGitOdb new.
	database autoRelease.
	self withReturnHandlerDo: [
		self
			repository_odb: database
			repo: self ].
		
	^ database