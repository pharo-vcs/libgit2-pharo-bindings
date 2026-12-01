converting
asDateAndTime
	"libgit2 stores the offset in minutes"

	^ (DateAndTime fromUnixTime: self time) offset: (Duration minutes: self offset)