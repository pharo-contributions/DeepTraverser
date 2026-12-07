"
I check that `deep:` traversals of the subclasses give the same results as the built-in `allSubclasses`.
"
Class {
	#name : 'DeepTraverserVsHardcodedTraversalsTest',
	#superclass : 'TestCase',
	#category : 'DeepTraverser-Tests-Extensions',
	#package : 'DeepTraverser-Tests',
	#tag : 'Extensions'
}

{ #category : 'tests' }
DeepTraverserVsHardcodedTraversalsTest >> testSubclassesOfMultipleClasses [
	self 
		assert: ({ Collection . Exception } deepCollect: #subclasses as: Set) size
		equals: (Collection allSubclasses , Exception allSubclasses) asSet size
]

{ #category : 'tests' }
DeepTraverserVsHardcodedTraversalsTest >> testSubclassesOfOneClass [
	self 
		assert: (Collection deepCollect: #subclasses as: Set) size
		equals: Collection allSubclasses size
]

{ #category : 'tests' }
DeepTraverserVsHardcodedTraversalsTest >> testSubclassesOfOneClassInAnArray [
	self 
		assert: ({ Collection } deepCollect: #subclasses as: Set) size
		equals: Collection allSubclasses size
]

{ #category : 'tests' }
DeepTraverserVsHardcodedTraversalsTest >> testWithSubclassesOfMultipleClasses [
	self 
		assert: ({ Collection . Exception } withDeepCollect: #subclasses as: Set) size
		equals: (Collection withAllSubclasses , Exception withAllSubclasses) asSet size
]

{ #category : 'tests' }
DeepTraverserVsHardcodedTraversalsTest >> testWithSubclassesOfOneClass [
	self 
		assert: (Collection withDeepCollect: #subclasses as: Set) size
		equals: Collection withAllSubclasses size
]

{ #category : 'tests' }
DeepTraverserVsHardcodedTraversalsTest >> testWithSubclassesOfOneClassInAnArray [
	self 
		assert: ({ Collection } withDeepCollect: #subclasses as: Set) size
		equals: Collection withAllSubclasses size
]
