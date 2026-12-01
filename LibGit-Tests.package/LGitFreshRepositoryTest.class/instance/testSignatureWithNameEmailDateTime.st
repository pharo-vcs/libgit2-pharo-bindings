tests
testSignatureWithNameEmailDateTime

	| repo dateAndTime signature |
	repo := self newRepo state3Opened.
	dateAndTime := DateAndTime
		               year: 2026
		               month: 12
		               day: 1
		               hour: 10
		               minute: 30
		               second: 0
		               offset: 1 hour.

	signature := repo signatureWithName: 'Bärt Simpsón' email: 'bärtman@gótham.com' dateTime: dateAndTime.

	self assert: signature name equals: 'Bärt Simpsón'.
	self assert: signature email equals: 'bärtman@gótham.com'.
	self assert: signature dateAndTime equals: dateAndTime.
	self assert: signature dateAndTime offset equals: 1 hour.
	self assert: (self isRegisteredForRelease: signature)