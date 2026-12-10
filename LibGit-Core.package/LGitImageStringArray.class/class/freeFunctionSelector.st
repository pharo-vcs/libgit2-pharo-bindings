accessing
freeFunctionSelector
	"Answer the class-side selector that releases my external data.
	 My strings belong to the image, so libgit2 must not free them."

	^ #imageStrarrayFree: