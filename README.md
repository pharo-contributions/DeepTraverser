# DeepTraverser

DeepTraverser offers a library for traversing object graphs. It is inspired from an original implementation by Mariano Martinez Peck.

## Version management 

This project use semantic versionning to define the releases. This mean that each stable release of the project will get associate a version number of the form `vX.Y.Z`. 

- **X** define the major version number
- **Y** define the minor version number 
- **Z** define the patch version number

When a release contains only bug fixes, the patch number increase. When the release contains new features backward compatibles, the minor version increase. When the release contains breaking changes, the major version increase. 

Thus, it should be safe to depend on a fixed major version and on the floating tags of this project, see [CONTRIBUTING.md](CONTRIBUTING.md#releases-and-semantic-versioning).

## Smalltalk versions compatibility

| Version | Compatible Pharo versions |
|---------|---------------------------|
| master  | Pharo 6.1, Pharo 7, Pharo 8, Pharo 9, Pharo 10, Pharo 11, Pharo 12, Pharo 13, Pharo 14, Pharo 15 |

## Install DeepTraverser 

To install DeepTraverser on your Pharo image you can just execute the following script:

```Smalltalk
    Metacello new
    	githubUser: 'pharo-contributions' project: 'DeepTraverser' commitish: 'master' path: 'src';
    	baseline: 'DeepTraverser';
    	load
```

To add DeepTraverser to your baseline just add this:

```Smalltalk
    spec
    	baseline: 'DeepTraverser'
    	with: [ spec repository: 'github://pharo-contributions/DeepTraverser:master/src' ]
```

Note that you can replace #master by a tag such as #v1.0.0, #v1.0.x or #v1.x.x. The floating tags move to the latest release of their line, see [CONTRIBUTING.md](CONTRIBUTING.md#releases-and-semantic-versioning).

## Examples

```Smalltalk
Number
    deep: #subclasses 
    do: [:each | Transcript show: each; cr].

Number deepCollect: #subclasses.

Number
    deep: #subclasses 
    collect: #name.

Number 
    deep: #subclasses 
    do: [:each | Transcript show: each; cr]
    relationDo: [ :from :to | Transcript show: from; show: ' <-- '; show: to; cr ].
```