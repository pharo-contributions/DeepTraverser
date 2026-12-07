"
I am a traverser that runs an action on each node of an object graph. I extend `DeepTraverserWithoutAction`, and I do not track the edges between the nodes: use `DeepTraverser` for that.

`onNodeAction:` sets the action. It runs once on each node that the traversal reaches.

## Life cycle

1. A client creates me with `DeepTraverserWithoutEdges new`, then sets the graph with `on:startWith:` and the action with `onNodeAction:`.
2. `run`, inherited from `DeepTraverserWithoutAction`, calls the node action on each node it reaches.
3. `DeepTraverser` is a subclass of me that adds the edge actions.

## Variables

### Instance variables

- **onPickNextAction** (`BlockClosure`): picks the next node, set by `on:startWith:`.
- **onNodeAction** (`BlockClosure`): the action run on each node, set by `onNodeAction:`.
- **isActionAppliedOnCurrent** (`Boolean`): whether the node action runs on the current node. It is true after `on:startWith:`.
"
Class {
	#name : 'DeepTraverserWithoutEdges',
	#superclass : 'DeepTraverserWithoutAction',
	#instVars : [
		'onPickNextAction',
		'onNodeAction',
		'isActionAppliedOnCurrent'
	],
	#category : 'DeepTraverser-Core',
	#package : 'DeepTraverser',
	#tag : 'Core'
}

{ #category : 'deprecated' }
DeepTraverserWithoutEdges >> action [
	self deprecated: 'please use #onNodeAction instead'.
	^ self onNodeAction
]

{ #category : 'deprecated' }
DeepTraverserWithoutEdges >> action: anAction [
	self deprecated: 'please use #onNodeAction: instead'.
	self onNodeAction: anAction
]

{ #category : 'private' }
DeepTraverserWithoutEdges >> doNodeAction [
	" the current action phase "
	
	" decide whether to apply action on the first/initial nodes (or not) "
	isActionAppliedOnCurrent ifFalse: [ ^ self ].
	
	" handle the action for the current node "
	onNodeAction dtAction: current using: self.
]

{ #category : 'streaming' }
DeepTraverserWithoutEdges >> doPickNextNode [
	onPickNextAction value
]

{ #category : 'deprecated' }
DeepTraverserWithoutEdges >> firstObjectAction: anAction [
	self deprecated: 'please use one of the #on:* methods'.
	
]

{ #category : 'configuring' }
DeepTraverserWithoutEdges >> on: anObject1 startWith: anObject2 [
	super on: anObject1 startWith: anObject2.

	onPickNextAction := [ 
		current := objectsToTraverse removeFirst ].
	isActionAppliedOnCurrent := true
]

{ #category : 'configuring' }
DeepTraverserWithoutEdges >> on: anObject startWithAll: aCollection [
	super on: anObject startWithAll: aCollection.
	
	onPickNextAction := [ 
		current := objectsToTraverse removeFirst ].
	isActionAppliedOnCurrent := true
]

{ #category : 'configuring' }
DeepTraverserWithoutEdges >> on: anObject1 startWithout: anObject2 [
	super on: anObject1 startWithout: anObject2.

	onPickNextAction := [ 
		current := objectsToTraverse removeFirst.
		isActionAppliedOnCurrent notNil
			ifTrue: [ isActionAppliedOnCurrent := true. onPickNextAction := [ current := objectsToTraverse removeFirst ] ]
			ifFalse: [ isActionAppliedOnCurrent := false ] ].
	isActionAppliedOnCurrent := nil
]

{ #category : 'configuring' }
DeepTraverserWithoutEdges >> on: anObect startWithoutAll: aCollection [
	super on: anObect startWithoutAll: aCollection.
	
	onPickNextAction := [ 
		current := objectsToTraverse removeFirst.
		startObject isEmpty
			ifTrue: [ isActionAppliedOnCurrent := true. onPickNextAction := [ current := objectsToTraverse removeFirst ] ]
			ifFalse: [ isActionAppliedOnCurrent := false. startObject removeFirst. ] ].
	isActionAppliedOnCurrent := nil
]

{ #category : 'accessing' }
DeepTraverserWithoutEdges >> onNodeAction [
	^ onNodeAction
]

{ #category : 'accessing' }
DeepTraverserWithoutEdges >> onNodeAction: anObject [
	onNodeAction := anObject
]

{ #category : 'private' }
DeepTraverserWithoutEdges >> traverse: anObject [
	" this node has already been traversed "
	(self isTraversed: anObject) ifTrue: [ ^ self ].
	
	" this node is already scheduled/postponed for traversal "
	(self isToTraverse: anObject) ifTrue: [ ^ self ].
	
	" add this new node for the next traversal. adding must be at the end of the collection otherwise onPickNextAction/isActionAppliedOnCurrent will be corrupt "
	objectsToTraverse add: anObject.
	
]
