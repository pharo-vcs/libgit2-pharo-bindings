private
createPackForReference: aReference
	| odb walk packbuilder writepackHolder writepack stats progresscb packbuilderCallback |
	odb := self database.
	walk := (LGitRevwalk of: self)
		beSortedByCommitTime;
		pushReference: aReference;
		yourself.
	packbuilder := LGitPackBuilder new.
	packbuilder autoRelease.
	packbuilder packbuilder_new: packbuilder repo: self.	"hideCallback := LG2RevwalkHideCb on: [ :oid :payload |  ].
	LG2RevwalkH uniqueInstance
		revwalk_add_hide_cb: walk
		hide_cb: hideCallback
		payload: nil."
	[ walk hasNext ] whileTrue: [ 
		| commit tree |
		commit := walk next.
		tree := commit tree.
		packbuilder
			packbuilder_insert_commit: packbuilder id: commit id;
			packbuilder_insert_tree: packbuilder id: tree id.
		commit free.
		tree free ].
	progresscb := LGitTransferProgressCallback on: [ :progress :data | 0 ].
	"git_odb_write_pack writes a pointer to the write pack in this holder"
	writepackHolder := LGitOdbWritepack externalNew.
	writepackHolder autoRelease.
	writepackHolder withReturnHandlerDo: [
		writepackHolder
			odb_write_pack: writepackHolder
			db: odb
			progress_cb: progresscb
			progress_payload: ExternalAddress null ].
	writepack := LGitOdbWritepack fromHandle: (writepackHolder getHandle pointerAt: 1).
	stats := LGitTransferProgress externalNew.
	stats autoRelease.
	packbuilderCallback := LGitPackbuilderForeachCallback
		on: [ :buffer :length :payload | writepack appendWithBuffer: buffer length: length progress: stats ].
	[
	packbuilder withReturnHandlerDo: [ packbuilder packbuilder_foreach: packbuilder cb: packbuilderCallback payload: nil ].
	writepack commitWithProgress: stats ] ensure: [
		"Free now rather than when garbage collected: the object database keeps the new pack open, and Windows refuses to delete an open file"
		writepack free.
		packbuilder free.
		walk free.
		odb free ]