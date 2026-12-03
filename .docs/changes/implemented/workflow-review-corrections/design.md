# Design

## Structural changes
Mod: workflow/Escalate.md
Mod: workflow/GrillMe.md
Mod: workflow/CodeReview.md
Mod: workflow/Handoff.md
Mod: environments/mezhs/workflow/Handoff.md
Mod: workflow/AutomatedTests.md
Mod: workflow/Debug.md
Mod: workflow/init.md
Mod: Onboarding.md
Mod: workflow/Testing.md
Mod: wayne/catwoman.md
Mod: wayne/batman.md
Mod: wayne/robin.md
Mod: workflow/Approval.md
Mod: workflow/Specification.md
Mod: workflow/DesignSpecification.md

## Logical flow
GrillMe obtains clear decisions; Escalate applies and persists them. Approval requires explicit approval before advancing. CodeReview returns to Testing only when observable behavior needs live verification and automated tests are insufficient. Handoff escalates repeated investigations without progress. AutomatedTests classifies and records failures instead of repeatedly investigating unrelated failures. Default Testing requires live application testing or explicit owner approval for omission. Procedure calls return results unless the execution terminates.

## Change summary
- Modified procedure files: 16
- No new procedure abstractions.
