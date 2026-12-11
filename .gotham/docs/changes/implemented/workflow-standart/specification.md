# Workflow standard migration

## What
Add workflow/Standart.md and migrate Gotham's executable workflow to the agreed eight instruction types.

## Why
Keep workflow instructions self-explanatory to AI agents and structurally interpretable by a future deterministic runtime.

## Requirements
- Preserve role order, approval gates, procedure resolution and live-testing obligations.
- Use four-space nesting and one bullet per instruction.
- Use Ask with optional branches and custom outcomes.
- Retain Do, Read, Execute, While, For each, Return and End execution.
- Remove explicit variable management and Continue.
- Keep execution semantics in init.md and authoring rules in Standart.md.
- Report potential behavioral differences without silently changing unrelated workflow policy.
- Organize workflow files in Roles, Documents, Wayne, Owner, Execution, Repository and Analysis; keep init, Standart and Onboarding at the workflow root.
- Keep role ordering in Roles/Order.md and document design in Documents/Design.md.
- Preserve the three logical path roots and the matching environment override layout.
- Exclude the pending project release/versioning changes.

## Acceptance criteria
All Gotham executable procedures and its existing overrides use the standard; static checks identify reference and indentation problems; review identifies behavioral risks. Main is not modified without finalization approval.
