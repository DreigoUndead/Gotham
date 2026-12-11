# Gotham bootstrap

ID: gotham-bootstrap

## What

Extract the reusable workflow from MEŽS and establish Gotham as its own
instruction repository.

## Why

Reuse the workflow across projects and execution environments without
duplicating generic instructions.

## Acceptance criteria

- Preserve the original workflow's approval, validation, recursion and
  independent handoff responsibilities.
- Separate project rules, repository strategy and environment behavior.
- Define documentation maintenance and scoped warning reporting.
- Keep role instructions separate and development entry points explicit.

## How

Source: [MEŽS workflow-research-design-reflection](https://github.com/DreigoUndead/Mezhs/tree/3bd96c33b42498966611c0e968be26d1dc8d07e2).

Use `wayne/`, `roles/`, `skills/`, `conventions/` and
`environments/`. Rename Deploy to Finalize. Keep the existing MEŽS
repository and release strategy as the default. Keep MEŽS product
testing, product-specific debugging guidance and generated data outside Gotham.
Use the project-owned `.gotham/docs/` structure for documentation.
Use explicit project and environment overrides.

## Steps

1. Establish the design with the owner.
2. Extract and generalize the instructions.
3. Check structural consistency and relative references.
4. Publish the initial workflow to the new repository.

## Verification

Check the complete candidate tree for relative links and relocated files.
Inspect approval gates, recursion, rule ownership and environment separation.
Environment profiles have not been tested in actual development executions.
No separate independent reviewer participated in the bootstrap.

## Changes

### 2026-12-01 — Bootstrap decisions

**Authority:** Owner decisions in the Gotham design discussion.
**Change:** Use the shared workflow directly, without revision pinning.
Select one environment with explicit identification or runtime evidence.
Record unrelated findings as warnings for Reflection.
Defer onboarding, external orchestration and README/changelog conventions.
**Trade-off:** Environment profiles are initial guidance; validate them
during actual adoption. This bootstrap establishes the first accepted
workflow; later changes follow the accepted workflow.
