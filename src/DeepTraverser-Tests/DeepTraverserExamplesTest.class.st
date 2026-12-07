"
I check that every example of DeepTraverserExamples, a method with the example pragma, runs without error.
"
Class {
	#name : 'DeepTraverserExamplesTest',
	#superclass : 'TestCase',
	#category : 'DeepTraverser-Tests-Examples',
	#package : 'DeepTraverser-Tests',
	#tag : 'Examples'
}

{ #category : 'tests' }
DeepTraverserExamplesTest >> testEveryExampleRuns [

	| examples |
	examples := DeepTraverserExamples methods select: [ :each | each hasPragmaNamed: #example ].
	self deny: examples isEmpty.
	examples do: [ :each | DeepTraverserExamples new perform: each selector ]
]
