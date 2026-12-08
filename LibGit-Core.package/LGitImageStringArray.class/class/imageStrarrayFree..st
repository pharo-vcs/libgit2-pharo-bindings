libgit - calls
imageStrarrayFree: aHandle
	"Free a git_strarray created by LGitStringArray class>>withAll:. The string
	 pointer array and every string were allocated by the image, so they are
	 released here with the image allocator. On Windows the VM links the UCRT
	 while libgit2 links msvcrt: freeing these pointers from libgit2 would
	 corrupt the heap."

	| count strings string |
	(aHandle isNil or: [ aHandle isNull ]) ifTrue: [ ^ self ].

	count := aHandle platformSizeTAt: OFFSET_PRIM_COUNT.
	strings := aHandle pointerAt: OFFSET_PRIM_STRINGS.

	(strings isNil or: [ strings isNull ]) ifFalse: [
			1 to: count do: [ :index |
					string := strings pointerAt: 1 + (index - 1 * Smalltalk wordSize).
					(string isNil or: [ string isNull ]) ifFalse: [ string free ] ].
			strings free ].

	aHandle free