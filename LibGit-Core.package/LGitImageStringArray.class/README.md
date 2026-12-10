I am a git_strarray whose string pointer array and strings are allocated by the image (see my class-side withAll:).

I exist because libgit2 must never free image-allocated memory: on Windows the Pharo VM links the UCRT while libgit2 links msvcrt, so freeing a pointer across those runtimes corrupts the process heap.

The inherited git_strarray_free is only correct for LGitStringArray instances whose strings libgit2 itself allocated (see LGitRepository>>allRemotes, LGitRepository>>tags and LGitRemote>>refSpecs).