helpers
garbageCollectAndFinalize
	"Libgit objects are released by the finalization process after a garbage collection, and are only collected by a later one. We wait after each collection to let the finalization process run whatever the priority of the test process."

	3 timesRepeat: [
		SmalltalkImage current garbageCollect.
		(Delay forMilliseconds: 10) wait ]