"
Baseline to load the project DeepTraverser
"
Class {
	#name : 'BaselineOfDeepTraverser',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfDeepTraverser',
	#package : 'BaselineOfDeepTraverser'
}

{ #category : 'baselines' }
BaselineOfDeepTraverser >> baseline: spec [

	<baseline>
	spec for: #common do: [ "Packages"
			spec
				package: 'DeepTraverser';
				package: 'DeepTraverser-Examples' with: [ spec requires: #( 'DeepTraverser' ) ];
				package: 'DeepTraverser-Tests' with: [ spec requires: #( 'DeepTraverser' ) ]. "Groups"
			spec
				group: 'default' with: #( 'Core' 'Tests' 'Examples' );
				group: 'Core' with: #( 'DeepTraverser' );
				group: 'Examples' with: #( 'DeepTraverser-Examples' );
				group: 'Tests' with: #( 'DeepTraverser-Tests' ) ].

	spec for: (self pharoVersionsFrom: 9) do: [
			spec package: 'DeepTraverser-Spec' with: [ spec requires: #( 'DeepTraverser' ) ].
			spec group: 'Core' with: #( 'DeepTraverser-Spec' ) ].

	spec for: #( #'pharo6.x' #'pharo7.x' #'pharo8.x' ) do: [
			spec package: 'DeepTraverser-GT' with: [ spec requires: #( 'DeepTraverser' ) ].
			spec group: 'Core' with: #( 'DeepTraverser-GT' ) ]
]

{ #category : 'dependencies' }
BaselineOfDeepTraverser >> gtToolkitExamplesEngine: spec [
	spec
		baseline: 'GToolkitExamplesEngine'
		with: [ spec repository: 'github://feenkcom/gtoolkit-examples/src' ]
]

{ #category : 'baselines' }
BaselineOfDeepTraverser >> pharoVersionsFrom: aVersion [

	^ (aVersion to: SystemVersion current major) collect: [ :v | ('pharo' , v asString , '.x') asSymbol ]
]
