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

### 2026-12-05 — Logical path references

- Agreed: Owner approved the new init.md and Standart.md path rules. Retain separate New change and Bug fix classifications. Migrate references before physical directory moves.
- Changed: Use [workflow], [operating] and [project] for explicit procedure and file references. Identify overrides once. Require connected Git tools for supported operations when available. Preserve concrete bootstrap links, dynamically identified file references and historical task records.
- Findings: Onboarding.md, Standart.md and wayne/ still reside outside the new workflow root. The intermediate branch is not ready for execution until those files move and physical documentation links are updated. External project overrides, including MEŽS Testing.md, require separate migration. No live verification performed.

### 2026-12-05 — Merge workflow context narrowing

- Agreed: Merge fix/workflow-context-narrowing into workflow-standart. Retain the approved syntax and logical path roots.
- Changed: Separate correction history in changes.md from execution history in steps.md. Add Commit.md and persist step results before role transitions and recursive handoffs. Return automated test results to the caller.
- Changed: Load only the specification and existing design during assigned-role initialization. Load correction history during finding validation, and both histories during Reflection. Keep the approved conditional, single read of Standart.md.
- Changed: Use numbered role steps and synchronized handoff prompts without generic Set or Increment instructions. Escalate review findings that invalidate previous corrections. Remove the incoming branch's rejected handoff progress checks.
- Changed: Preserve immediate persistence of owner escalation decisions after Changes.md no longer commits. Allow absent design and correction history in their legitimate initial-task cases.
- Findings: The directory migration and external MEŽS override migration remain pending. A Joker-only CodeReview finding can need correction history when Catwoman has not loaded it. Review this case before deployment. Review Finalize step persistence against project-specific release rules. The pre-existing failed MEŽS handoff and unresolved Debug cause risks remain open. No live execution was tested.

### 2026-12-05 — Directory restructuring

- Agreed: Owner approved Roles/Order.md, Documents/Design.md, and the Roles, Documents, Wayne, Owner, Execution, Repository and Analysis groups.
- Changed: Move procedures to the approved directories, including the MEŽS environment Handoff override. Update logical references, active design and documentation links. Retain the root legacy workflow.md entry point.
- Findings: External project override paths and syntax still require migration before deployment. No live execution was tested.

### 2026-12-05 — Finalization approval

- Agreed: Owner approved integration into Gotham main.
- Completed: Static directory and reference checks passed across 32 workflow files and 78 logical references. Six entry-point and documentation files checked without unresolved references. Context-narrowing branch is included in the candidate history.
- Changed: Archive the task records in the implemented directory.
- Findings: Live agent execution was not tested. External project overrides still need migration. Previously recorded behavioral risks remain open. No version, changelog or release tag is required for Gotham.
