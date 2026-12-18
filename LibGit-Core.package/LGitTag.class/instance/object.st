accessing
object
	| peeled |
	peeled := LGitObject of: self repository.
	peeled autoRelease.
	self tag_peel: peeled.
	^ peeled concreteObject