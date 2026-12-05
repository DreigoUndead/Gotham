# CodeReview

- Ask: Are you familiar with [operating]/changes.md?
    - No:
        - Read: [operating]/changes.md
- Do: Take previous decisions, corrections and accepted risks into account when evaluating findings.

- Do: Review implemented changes against the specification and approved design.

- Execute: [workflow]/wayne/batman.md
- Execute: [workflow]/wayne/joker.md
- Do: Address confirmed findings.

- Ask: Were code changes made?
    - Yes:
        - Execute: [workflow]/AutomatedTests.md

- Ask: Do the corrections change observable behavior for which previous verification
       is no longer sufficient and automated tests cannot establish correctness?
    - Yes:
        - Do: Identify the specific scenarios requiring live verification.
        - Execute: [workflow]/Changes.md
        - Execute: [workflow]/Handoff.md with Testing as the assigned role.

- Ask: Do the corrections require further independent review?
    - Yes:
        - Execute: [workflow]/Changes.md
        - Execute: [workflow]/Handoff.md with CodeReview as the assigned role.

- Execute: [workflow]/Approval.md
- Execute: [workflow]/Changes.md
- Execute: [workflow]/RoleSwitch.md
