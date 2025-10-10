Extension { #name : 'DeepTraverserWithoutAction' }

{ #category : '*DeepTraverser-Spec' }
DeepTraverserWithoutAction >> inspectionObjectTraversed: aBuilder [

	<inspectorPresentationOrder: 2 title: 'Traversed'>
	^ aBuilder newList
		  addStyle: 'stList';
		  display: [ :each | each printString ];
		  items: self traversedObjects;
		  yourself
]
