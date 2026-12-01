instance creation
of: aRepository
	"Revision walkers are owned by the caller, so they are freed when garbage collected. Every creator goes through here."

	^ (super of: aRepository)
		createNew;
		autoRelease;
		yourself