# Preserved scratch-branch history

This directory preserves five focused commits from the local research branch and
its tracked, uncommitted working-tree changes. It is an archival patch series,
not a patch to apply on top of the current canonical branch: that branch has
advanced independently and these same files now have different content.

To reconstruct the scratch branch in a disposable clone of this repository,
checkout the sanitized common base commit `4f32f0146f2f759e2c654d7adb7d2fc4e53e453a`,
apply the numbered messages in `commits/` with `git am` in lexical order, then
apply `uncommitted-tracked-changes.patch`. The patches and manifests are publication-redacted (worker IDs and local machine paths are replaced); their hashes bind the sanitized bytes. The archive manifest records the sanitized base, original scratch branch-head provenance, and patch hashes. Review before using or merging; later
canonical commits may already contain, supersede or correct some material.

This records the research sequence without overwriting newer canonical files.
