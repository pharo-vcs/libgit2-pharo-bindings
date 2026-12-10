instance creation
withAll: stringCollection
	"Allocate an instance on the external heap and initialize it with
	 <stringCollection>. Both the strings and their pointer array are allocated
	 by the image, so the instance must be freed by the image too: libgit2 must
	 not free them (see LGitImageStringArray)."

	^ LGitImageStringArray externalNew
		  count: stringCollection size;
		  strings: stringCollection;
		  autoRelease;
		  yourself