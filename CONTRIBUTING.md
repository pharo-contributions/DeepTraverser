# Contributing to DeepTraverser

## Branches

DeepTraverser has one long-lived branch, `master`. It holds the code that we release, and it is the branch that pull requests target.

Every change is made on a feature branch created from `master`, named after the change, for example `fix-expected-size`. The feature branch is merged back into `master` through a pull request. We do not use the `development` branch anymore, so a pull request must not target it.

## Releases and semantic versioning

This project uses semantic versioning. Each release is tagged `vX.Y.Z`:

- **X** is the major version. It changes for breaking changes.
- **Y** is the minor version. It changes for new features that stay backward compatible.
- **Z** is the patch version. It changes for bug fixes.

Every change merged into `master` is released. To release, publish a GitHub release with a tag `vX.Y.Z` on `master`. Publishing the release runs the workflow `.github/workflows/floating-tags.yml`, which moves the floating tags `vX.Y.x` and `vX.x.x` to the new release.

Thus, it should be safe to depend on a fixed major version and on the floating tags of this project, see the README.

## Dependencies on floating versions

DeepTraverser currently has no dependencies on other Pharo projects. When it adds one, depend on a floating version, `vX.Y.x` or `vX.x.x`, rather than on a branch or an exact version. A branch can change at any time and is not reproducible.

## Pharo versions

The workflow `.github/workflows/ci.yml` runs the tests on every Pharo version listed in its matrix. A change must keep the tests passing on every version listed in the compatibility table of the README. When you add or drop a Pharo version, update both the workflow and the README.
