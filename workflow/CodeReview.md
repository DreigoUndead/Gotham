# CodeReview

- Do: Review implemented changes against the specification and approved design.

- Execute: [workflow]/wayne/batman.md
- Execute: [workflow]/wayne/joker.md

- For each confirmed finding:
    - Ask: Does the finding invalidate a previous correction?
        - Yes:
            - Execute: [workflow]/Escalate.md
        - No:
            - Do: Correct the identified problem.

- Ask: Were code changes made?
    - Yes:
        - Execute: [workflow]/AutomatedTests.md

- Ask: Were any corrections made or decisions accepted?
    - Yes:
        - Execute: [workflow]/Changes.md

- Ask: Do the corrections change observable behavior for which previous verification
       is no longer sufficient and automated tests cannot establish correctness?
    - Yes:
        - Do: Identify the specific scenarios requiring live verification.
        - Execute: [workflow]/Commit.md
        - Execute: [workflow]/Handoff.md with Testing as the assigned role.

- Ask: Do the corrections require further independent review?
    - Yes:
        - Execute: [workflow]/Commit.md
        - Execute: [workflow]/Handoff.md with CodeReview as the assigned role.

- Execute: [workflow]/Approval.md
- Execute: [workflow]/RoleSwitch.md
