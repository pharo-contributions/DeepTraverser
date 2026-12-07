"
I am the base class of the traverser tests. My subclasses set `graph` in `setUp`, a dictionary from each node to its next nodes. `testImplementations` checks that every subclass of `DeepTraverserWithoutAction` gives the same result on that graph.

## Variables

### Instance variables

- **graph** (`Dictionary of Object to Array`): the nodes of the test graph and their next nodes.
"
Class {
	#name : 'DeepTraverserGraphTest',
	#superclass : 'TestCase',
	#instVars : [
		'graph'
	],
	#category : 'DeepTraverser-Tests-Graphs',
	#package : 'DeepTraverser-Tests',
	#tag : 'Graphs'
}

{ #category : 'testing' }
DeepTraverserGraphTest class >> isAbstract [
	^ self == DeepTraverserGraphTest
]

{ #category : 'private' }
DeepTraverserGraphTest >> nextGraphElementsFrom: each [
	^ graph at: each ifAbsent: [ #() ]
]

{ #category : 'running' }
DeepTraverserGraphTest >> setUp [
	super setUp.
	
	graph := Dictionary new.
	graph at: 0 put: { 1 }.
	graph at: 1 put: { 2 . 3 }.
	graph at: 2 put: { 3 }.
	graph at: 4 put: { 3 }.
	graph at: 10 put: { 11 }
]

{ #category : 'tests' }
DeepTraverserGraphTest >> testImplementations [

	| results |
	results := DeepTraverserWithoutAction withAllSubclasses collect: [ :class |
			           (class new
				            onNodeTraverse: [ :each | self nextGraphElementsFrom: each ];
				            on: graph startWith: 0;
				            yourself) upToEnd ].

	self assert: results isNotEmpty.
	self assert: (results allSatisfy: [ :each | each isNotEmpty ]).
	self assert: results asSet size equals: 1
]
