accessing
runner

	^ runner ifNil: [ 
		runner := TFProcessLocalWorker new 
			defaultWorker: (TFWorker named: 'libgit2');
			yourself ]