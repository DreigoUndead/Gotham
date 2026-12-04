# CodeReview

- Ask: Are you familiar with the task's changes.md?
    - No:
        - Read: changes.md in the task directory.
- Do: Take previous decisions, corrections and accepted risks into account when evaluating findings.

- Do: Review implemented changes against the specification and approved design.

- Execute: ../wayne/batman.md
- Execute: ../wayne/joker.md
- Do: Address confirmed findings.

- Ask: Were code changes made?
    - Yes:
        - Execute: AutomatedTests.md

- Ask: Do the corrections change observable behavior for which previous verification
       is no longer sufficient and automated tests cannot establish correctness?
    - Yes:
        - Do: Identify the specific scenarios requiring live verification.
        - Execute: Changes.md
        - Execute: Handoff.md with Testing as the assigned role.

- Ask: Do the corrections require further independent review?
    - Yes:
        - Execute: Changes.md
        - Execute: Handoff.md with CodeReview as the assigned role.

- Execute: Approval.md
- Execute: Changes.md
- Execute: RoleSwitch.md
