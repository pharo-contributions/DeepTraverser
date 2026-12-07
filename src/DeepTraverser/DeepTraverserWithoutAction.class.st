"
I am a traverser that walks an object graph one node at a time, and I stream the nodes I visit.

The graph is defined by `onNodeTraverse:`, which answers the next nodes of a node. The start objects are given with `on:startWith:` or `on:startWithAll:`. Use `next` and `hasNext` to step through the graph, or `run` to walk all of it. Messages such as `upTo:`, `select:`, `collect:` and `upToEnd` read the stream of visited nodes.

## Life cycle

1. A client creates me with `DeepTraverserWithoutAction new` and sets `onNodeTraverse:`.
2. `on:startWith:` (or `on:startWithAll:`) sets the graph and the start objects, and keeps an initializer for `reset`.
3. Each `next` picks the next node, records it as traversed and answers it. `run` calls `next` until `hasNext` is false.
4. `DeepTraverserWithoutEdges` and `DeepTraverser` add actions on the nodes and on the edges.

## Usage

- I am stateful: a traversal uses up my stream. Call `reset`, or send `on:startWith:` again, to traverse the graph another time.

## Variables

### Instance variables

- **object** (`Object`): the graph given to `on:startWith:`.
- **onNodeTraverse** (`BlockClosure`): answers the next nodes of a node, set by `onNodeTraverse:`.
- **objectsToTraverse** (`OrderedCollection of Object`): the nodes waiting to be picked.
- **initializer** (`BlockClosure`): restarts the traversal, used by `reset`.
- **current** (`Object`): the node being handled, nil before the first `next`.
- **previous** (`Object`): the node handled before `current`.
- **startObject** (`Object`): the start objects given to `on:startWith:`.
- **expectedSize** (`Integer`): the size hint for the identity sets, 100 by default.
- **traversedObjects** (`IdentitySet`): the nodes already picked.
"
Class {
	#name : 'DeepTraverserWithoutAction',
	#superclass : 'Object',
	#instVars : [
		'object',
		'onNodeTraverse',
		'objectsToTraverse',
		'initializer',
		'current',
		'previous',
		'startObject',
		'expectedSize',
		'traversedObjects'
	],
	#category : 'DeepTraverser-Core',
	#package : 'DeepTraverser',
	#tag : 'Core'
}

{ #category : 'testing' }
DeepTraverserWithoutAction >> atEnd [
	^ self hasNext not
]

{ #category : 'enumerating' }
DeepTraverserWithoutAction >> collect: aBlock [
	^ self collect: aBlock as: OrderedCollection 
]

{ #category : 'enumerating' }
DeepTraverserWithoutAction >> collect: aBlock as: aCollectionClass [
	| newCollection |
	newCollection := aCollectionClass new.
	self do: [ :each |
		newCollection add: (aBlock value: each) ].
	^ newCollection
]

{ #category : 'streaming' }
DeepTraverserWithoutAction >> current [
	^ current
]

{ #category : 'enumerating' }
DeepTraverserWithoutAction >> do: aBlock [
	self reset.
	[ self hasNext ] 
		whileTrue: [ aBlock value: self next ]
]

{ #category : 'private' }
DeepTraverserWithoutAction >> doNodeAction [
]

{ #category : 'private' }
DeepTraverserWithoutAction >> doNodeTraverse [
	" the current traversal phase "
	
	" always traverse a scheduled node "
	onNodeTraverse dtTraverse: current using: self.	

]

{ #category : 'streaming' }
DeepTraverserWithoutAction >> doPickCurrentNode [
	current := objectsToTraverse removeFirst
]

{ #category : 'private' }
DeepTraverserWithoutAction >> doPickNextNode [
	current := objectsToTraverse removeFirst
]

{ #category : 'accessing' }
DeepTraverserWithoutAction >> expectedSize [
	^ expectedSize ifNil: [ expectedSize := 100 ]
]

{ #category : 'accessing' }
DeepTraverserWithoutAction >> expectedSize: anNumber [
	expectedSize := expectedSize
]

{ #category : 'testing' }
DeepTraverserWithoutAction >> hasNext [
	^ objectsToTraverse isEmptyOrNil not
]

{ #category : 'private' }
DeepTraverserWithoutAction >> isToTraverse: anObject [
	" return true if anObject has not been scheduled/postponed for later traversal and action "
	objectsToTraverse reverseDo: [ :each | 
		each == anObject ifTrue: [ 
			^ true ] ].
	^ false
]

{ #category : 'private' }
DeepTraverserWithoutAction >> isTraversed: anObject [
	" return true if anObject has already been traversed and action was performed "
	^ traversedObjects includes: anObject
]

{ #category : 'streaming' }
DeepTraverserWithoutAction >> next [
	previous := current.
	self doPickNextNode.
	traversedObjects add: current.
	self doNodeTraverse.
	self doNodeAction.
	^ current
]

{ #category : 'streaming' }
DeepTraverserWithoutAction >> next: anInteger [
	| index newArray |
	index := 0.
	newArray := Array new: anInteger.
	[ index < anInteger and: [ self hasNext ] ] whileTrue: [ 
		newArray at: (index := index + 1) put: self next ].
	^ newArray copyFrom: 1 to: index	
]

{ #category : 'accessing' }
DeepTraverserWithoutAction >> objectsTraversed [

	self deprecated: 'Use #traversedObjects' transformWith: '`@rcv objectsTraversed' -> '`@rcv traversedObjects'.
	^ self traversedObjects
]

{ #category : 'configuring' }
DeepTraverserWithoutAction >> on: anObject [
	" traverse anObject. start traversal using anObject and apply the action on all objects "
	self on: self startWith: anObject
]

{ #category : 'configuring' }
DeepTraverserWithoutAction >> on: anObject1 startWith: anObject2 [
	" traverse anObject1. start traversal using anObject2 and apply the action on all objects "
	initializer := [ self on: anObject1 startWith: anObject2 ].
	
	" reset everything "
	object := anObject1.
	startObject := anObject2.
	current := nil.
	previous := nil.
	objectsToTraverse := OrderedCollection new. " traversal  phase 2 check / slow check [reversed for better speed ], quick add "
	traversedObjects := IdentitySet new: self expectedSize. " traversal phase 1 check / quick check, slow add"
	startObject dtTraverseStartUsing: self.
]

{ #category : 'configuring' }
DeepTraverserWithoutAction >> on: anObect startWithAll: aCollection [
	" traverse anObject. start traversal using aCollection but do not apply action on items of aCollection "
	initializer := [ self on: anObect startWithAll: aCollection ].
	
	" reset everything "
	object := anObect.
	startObject := aCollection asOrderedCollection.
	current := nil.
	previous := nil.
	objectsToTraverse := OrderedCollection new: aCollection size. " traversal  phase 2 check / slow check [reversed for better speed ], quick add "
	traversedObjects := IdentitySet new: self expectedSize. " traversal phase 1 check / quick check, slow add"
	startObject dtTraverseStartUsing: self.
]

{ #category : 'configuring' }
DeepTraverserWithoutAction >> on: anObject1 startWithout: anObject2 [
	" traverse anObject1. start traversal using anObject2 but do not apply action on anObject2 "
	initializer := [ self on: anObject1 startWithout: anObject2 ].
	
	" reset everything "
	object := anObject1.
	startObject := anObject2.
	current := nil.
	previous := nil.
	objectsToTraverse := OrderedCollection new. " traversal  phase 2 check / slow check [reversed for better speed ], quick add "
	traversedObjects := IdentitySet new: self expectedSize. " traversal phase 1 check / quick check, slow add"
	startObject dtTraverseStartUsing: self.
]

{ #category : 'configuring' }
DeepTraverserWithoutAction >> on: anObect startWithoutAll: aCollection [
	" traverse anObject. start traversal using aCollection but do not apply action on items of aCollection "
	initializer := [ self on: anObect startWithoutAll: aCollection ].
	
	" reset everything "
	object := anObect.
	startObject := aCollection asOrderedCollection.
	current := nil.
	previous := nil.
	objectsToTraverse := OrderedCollection new: aCollection size. " traversal  phase 2 check / slow check [reversed for better speed ], quick add "
	traversedObjects := IdentitySet new: self expectedSize. " traversal phase 1 check / quick check, slow add"
	startObject dtTraverseStartUsing: self.
]

{ #category : 'accessing' }
DeepTraverserWithoutAction >> onNodeTraverse [
	^ onNodeTraverse
]

{ #category : 'accessing' }
DeepTraverserWithoutAction >> onNodeTraverse: anObject [
	onNodeTraverse := anObject
]

{ #category : 'streaming' }
DeepTraverserWithoutAction >> position [
	^ traversedObjects size
]

{ #category : 'streaming' }
DeepTraverserWithoutAction >> previous [
	^ previous
]

{ #category : 'enumerating' }
DeepTraverserWithoutAction >> reject: aBlock [
	^ self reject: aBlock as: OrderedCollection 
]

{ #category : 'enumerating' }
DeepTraverserWithoutAction >> reject: aBlock as: aCollectionClass [
	^ self select: [ :each | (aBlock value: each) not ] as: aCollectionClass
]

{ #category : 'streaming' }
DeepTraverserWithoutAction >> reset [
	initializer value
]

{ #category : 'private' }
DeepTraverserWithoutAction >> run [
	self reset.
	[ self hasNext ] 
		whileTrue: [ self next ]
]

{ #category : 'enumerating' }
DeepTraverserWithoutAction >> select: aBlock [
	^ self select: aBlock as: OrderedCollection 
]

{ #category : 'enumerating' }
DeepTraverserWithoutAction >> select: aBlock as: aCollectionClass [
	| newCollection |
	newCollection := aCollectionClass new.
	self do: [ :each |
		(aBlock value: each) ifTrue: [ 
			newCollection add: each ] ].
	^ newCollection
]

{ #category : 'private' }
DeepTraverserWithoutAction >> traverse: anObject [
	" this node has already been traversed "
	(self isTraversed: anObject) ifTrue: [ ^ self ].
	
	" this node is already scheduled/postponed for traversal "
	(self isToTraverse: anObject) ifTrue: [ ^ self ].

	" add this new node for the next traversal "
	objectsToTraverse add: anObject.
]

{ #category : 'private' }
DeepTraverserWithoutAction >> traverseStart: anObject [
	objectsToTraverse add: anObject
]

{ #category : 'deprecated' }
DeepTraverserWithoutAction >> traversedObjects [

	^ traversedObjects
]

{ #category : 'deprecated' }
DeepTraverserWithoutAction >> traverser [
	self deprecated: 'please use #onNodeTraverse instead'.
	^ self onNodeTraverse
]

{ #category : 'deprecated' }
DeepTraverserWithoutAction >> traverser: aBlock [
	self deprecated: 'please use #onNodeTraverse: instead'.
	self onNodeTraverse: aBlock
]

{ #category : 'streaming' }
DeepTraverserWithoutAction >> upTo: anObject [
	| newArray |
	newArray := OrderedCollection new.
	[ self hasNext and: [ (self next = anObject) not ] ] whileTrue: [ 
		newArray add: current ].
	^ newArray
]

{ #category : 'streaming' }
DeepTraverserWithoutAction >> upToAny: aCollection [
	^ self upToAnyMatching: [ :each | aCollection includes: each ]
]

{ #category : 'streaming' }
DeepTraverserWithoutAction >> upToAnyMatching: aBlock [
	| newArray |
	newArray := OrderedCollection new.
	[ self hasNext and: [ (aBlock value: self next) not ] ] whileTrue: [ 
		newArray add: current ].
	^ newArray
]

{ #category : 'streaming' }
DeepTraverserWithoutAction >> upToEnd [
	| newArray |
	newArray := OrderedCollection new.
	[ self hasNext ] whileTrue: [ 
		newArray add: self next ].
	^ newArray
]
