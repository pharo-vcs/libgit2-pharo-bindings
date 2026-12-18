helpers
commitUniqueContentIn: aRepository
	"Commit on top of the head a content that no other wrapper has. The registry compares with #=, so a registration test would otherwise pass thanks to an equal object registered by someone else."

	| name tree author |
	name := UUID new asString36.
	tree := self treeIn: aRepository withEntryNamed: name.
	author := LGitSignature name: 'Bart Simpson' email: 'bartman@gotham.com'.
	(LGitCommitBuilder of: aRepository)
		tree: tree;
		message: name;
		parents: { aRepository head object };
		updateReference: 'refs/heads/master';
		author: author;
		committer: author;
		writeCommit.
	"The builder needed this tree, which is registered and equal to the one of the commit. Once freed, it equals no other."
	tree free