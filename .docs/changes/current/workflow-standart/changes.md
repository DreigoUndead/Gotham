# Changes

### 2026-12-04 — Standard migration

- Agreed: Owner approved the eight instruction types, optional and custom Ask outcomes, four-space nesting, no explicit variable management, and requested Standart.md on a new branch.
- Changed: Migrate executable Gotham procedures, entry points and existing overrides. Keep workflow/Workflow.md as role-order reference data. Preserve project instructions as policies, and link the authoring standard from project instructions and documentation.
- Findings: Behavioral review and static checks are required. No live agent tests have been run. Versioning and CHANGELOG.md changes are excluded.

### 2026-12-04 — Static review

- Completed: Reviewed all 32 migrated executable files against the prior procedures and checked the new authoring standard. Role order is unchanged. The main branch remains unchanged.
- Changed: Normalize procedure arguments to the accepted with form, remove redundant call qualifiers and clarify Catwoman's eligibility condition and the Testing approval guard.
- Findings: The unknown-outcome and incomplete-action rules now explicitly prevent silent continuation. Task directory references rely on task identity rather than mutable placeholders. These are intended changes, but require live verification. Catwoman's combined eligibility question preserves the old skip condition for known answers. The existing MEŽS Handoff override can return without a verified successor after failure; the existing Debug procedure can continue after an escalation without an established cause. These pre-existing behavioral risks are not corrected by this syntax migration. No live agent tests have been run.

### 2026-12-04 — Authoring standard references

- Changed: Reference Standart.md in Onboarding before preparing project procedures and overrides, and in Reflection before recommending improvements.

### 2026-12-04 — Simplify standard references

- Changed: Incorporate the authoring standard into the existing onboarding preparation action. Read the standard during reflection only for findings caused by the workflow. Preserve recommendations for other findings.

### 2026-12-04 — Avoid repeated reads

- Changed: Identify finding causes before recommending improvements. Read Standart.md once if any finding is caused by the workflow, outside the recommendation loop.
