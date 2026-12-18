tests
testSignatureWithNameEmailDateTime

	| repo dateAndTime signature |
	repo := self newRepo state3Opened.
	"An offset that is not the one of the machine running the tests"
	dateAndTime := DateAndTime
		               year: 2026
		               month: 12
		               day: 1
		               hour: 10
		               minute: 30
		               second: 0
		               offset: 5 hours.

	signature := repo signatureWithName: 'Bärt Simpsón' email: 'bärtman@gótham.com' dateTime: dateAndTime.

	self assert: signature name equals: 'Bärt Simpsón'.
	self assert: signature email equals: 'bärtman@gótham.com'.
	self assert: signature dateAndTime equals: dateAndTime.
	self assert: signature dateAndTime offset equals: 5 hours.
	self assert: (self isRegisteredForRelease: signature)