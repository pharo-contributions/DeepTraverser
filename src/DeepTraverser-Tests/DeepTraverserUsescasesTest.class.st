"
I test the traversals that start from nil, alone or in a collection.
"
Class {
	#name : 'DeepTraverserUsescasesTest',
	#superclass : 'DeepTraverserGraphTest',
	#category : 'DeepTraverser-Tests-Graphs',
	#package : 'DeepTraverser-Tests',
	#tag : 'Graphs'
}

{ #category : 'tests' }
DeepTraverserUsescasesTest >> testStartCollectionWithNil [

	self assert: ({ (1 -> { nil }) } deepCollect: #value) equals: {  } asOrderedCollection
]

{ #category : 'tests' }
DeepTraverserUsescasesTest >> testStartWithNil [

	self assert: ({ 1. nil } withDeepCollect: [ :each | each ]) equals: { 1 } asOrderedCollection
]
