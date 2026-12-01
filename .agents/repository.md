# Gotham Repository Strategy

Apply [Repository](../conventions/repository.md) with the following
explicit overrides.

- Integration, step 3: Merge the approved task into main. Do not create a release.
- Integration, step 4: Verify the integrated revision and clean up the task branch.
- Workspace and authority: Treat approved integrations as approved releases
  for the purpose of main branch authority.
- Release rules, Changelog and Release finalization: Do not apply these sections.
  Gotham does not yet have a release versioning strategy.

Do not create a VERSION file, changelog or release tag solely because
the default strategy uses them.
