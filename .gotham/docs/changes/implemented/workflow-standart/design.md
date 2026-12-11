# Design

## Structural changes

Add: workflow/Standart.md // Authoring and review rules.
Add: workflow/Repository/Commit.md // Step history and persistence.
Rem: Onboarding.md // Move to workflow/Onboarding.md.
Add: workflow/Onboarding.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Workflow.md // Move to workflow/Roles/Order.md.
Add: workflow/Roles/Order.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Plan.md // Move to workflow/Roles/Plan.md.
Add: workflow/Roles/Plan.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Design.md // Move to workflow/Roles/Design.md.
Add: workflow/Roles/Design.md // Preserve procedure in the approved responsibility group.
Rem: workflow/PlanReview.md // Move to workflow/Roles/PlanReview.md.
Add: workflow/Roles/PlanReview.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Development.md // Move to workflow/Roles/Development.md.
Add: workflow/Roles/Development.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Testing.md // Move to workflow/Roles/Testing.md.
Add: workflow/Roles/Testing.md // Preserve procedure in the approved responsibility group.
Rem: workflow/CodeReview.md // Move to workflow/Roles/CodeReview.md.
Add: workflow/Roles/CodeReview.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Finalize.md // Move to workflow/Roles/Finalize.md.
Add: workflow/Roles/Finalize.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Reflection.md // Move to workflow/Roles/Reflection.md.
Add: workflow/Roles/Reflection.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Research.md // Move to workflow/Roles/Research.md.
Add: workflow/Roles/Research.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Specification.md // Move to workflow/Documents/Specification.md.
Add: workflow/Documents/Specification.md // Preserve procedure in the approved responsibility group.
Rem: workflow/DesignSpecification.md // Move to workflow/Documents/Design.md.
Add: workflow/Documents/Design.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Changes.md // Move to workflow/Documents/Changes.md.
Add: workflow/Documents/Changes.md // Preserve procedure in the approved responsibility group.
Rem: wayne/batman.md // Move to workflow/Wayne/Batman.md.
Add: workflow/Wayne/Batman.md // Preserve procedure in the approved responsibility group.
Rem: wayne/robin.md // Move to workflow/Wayne/Robin.md.
Add: workflow/Wayne/Robin.md // Preserve procedure in the approved responsibility group.
Rem: wayne/joker.md // Move to workflow/Wayne/Joker.md.
Add: workflow/Wayne/Joker.md // Preserve procedure in the approved responsibility group.
Rem: wayne/catwoman.md // Move to workflow/Wayne/Catwoman.md.
Add: workflow/Wayne/Catwoman.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Approval.md // Move to workflow/Owner/Approval.md.
Add: workflow/Owner/Approval.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Escalate.md // Move to workflow/Owner/Escalate.md.
Add: workflow/Owner/Escalate.md // Preserve procedure in the approved responsibility group.
Rem: workflow/GrillMe.md // Move to workflow/Owner/GrillMe.md.
Add: workflow/Owner/GrillMe.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Handoff.md // Move to workflow/Execution/Handoff.md.
Add: workflow/Execution/Handoff.md // Preserve procedure in the approved responsibility group.
Rem: workflow/RoleSwitch.md // Move to workflow/Execution/RoleSwitch.md.
Add: workflow/Execution/RoleSwitch.md // Preserve procedure in the approved responsibility group.
Rem: workflow/CreateBranch.md // Move to workflow/Repository/CreateBranch.md.
Add: workflow/Repository/CreateBranch.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Scope.md // Move to workflow/Analysis/Scope.md.
Add: workflow/Analysis/Scope.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Sanity.md // Move to workflow/Analysis/Sanity.md.
Add: workflow/Analysis/Sanity.md // Preserve procedure in the approved responsibility group.
Rem: workflow/Debug.md // Move to workflow/Analysis/Debug.md.
Add: workflow/Analysis/Debug.md // Preserve procedure in the approved responsibility group.
Rem: workflow/AutomatedTests.md // Move to workflow/Analysis/AutomatedTests.md.
Add: workflow/Analysis/AutomatedTests.md // Preserve procedure in the approved responsibility group.
Rem: environments/mezhs/workflow/Handoff.md // Move to environments/mezhs/workflow/Execution/Handoff.md.
Add: environments/mezhs/workflow/Execution/Handoff.md // Preserve procedure in the approved responsibility group.
Mod: workflow/init.md // Logical roots, override resolution and narrow initialization.
Mod: AGENTS.md // Bootstrap and onboarding references.
Mod: workflow.md // Retain legacy entry point and update role-order link.
Mod: .gotham/project.md // Authoring standard reference.
Mod: .gotham/finalize.md // Standard syntax.
Mod: README.md // Directory structure and reference changes.
Mod: .gotham/docs/architecture/overview.md // Directory responsibilities and logical roots.

## Logical flow

Preserve the role order in workflow/Roles/Order.md. Resolve workflow references against the project override, environment override and default workflow roots. Group workflow files into Roles, Documents, Wayne, Owner, Execution, Repository and Analysis. Keep init, Standart and Onboarding at the workflow root. Separate correction history from numbered execution steps. Preserve prior approval gates, conditional standard reads, and escalation persistence. Keep external project overrides outside the scope of this repository change.

## Change summary

- Six responsibility groups plus Roles (seven directories).
- One role-order reference file inside Roles.
- One new authoring standard and one new Commit procedure.
- No changes to the development role sequence.
