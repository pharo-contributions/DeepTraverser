"
Please describe the package using the class comment of the included manifest class. The manifest class also includes other additional metadata for the package. These meta data are used by other tools such as the SmalllintManifestChecker and the critics Browser
"
Class {
	#name : 'ManifestDeepTraverser',
	#superclass : 'PackageManifest',
	#category : 'DeepTraverser-Manifest',
	#package : 'DeepTraverser',
	#tag : 'Manifest'
}

{ #category : 'code-critics' }
ManifestDeepTraverser class >> ruleLiteralArrayCharactersRuleV1FalsePositive [

	<ignoreForCoverage>
	^ #(#(#(#RGPackageDefinition #(#DeepTraverser)) #'2026-12-07T17:01:21.753572+01:00') )
]
