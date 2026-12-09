# Kernel source and patches

This directory is reserved for the selected Apple XNU source baseline and HanoipDarwin kernel changes.

## Source policy

- Record the upstream repository URL, exact tag/commit, and source archive provenance.
- Preserve Apple's original copyright headers and license files.
- Keep HanoipDarwin changes as reviewable patches or clearly separated commits.
- Do not silently rewrite upstream source history.
- Do not commit generated object files or build output.

The existing AstraXNU worktree should be preserved until its exact revision and local modifications have been compared with the selected baseline. Kernel source integration is the next implementation task; this placeholder is not the kernel itself.
