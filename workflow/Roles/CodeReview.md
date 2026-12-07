# CodeReview

- Do: Review implemented changes against the specification and approved design.

- Execute: [workflow]/Wayne/Batman.md
- Execute: [workflow]/Wayne/Joker.md

- For each confirmed finding:
    - Ask: Does the finding invalidate a previous correction?
        - Yes:
            - Execute: [workflow]/Owner/Escalate.md
        - No:
            - Do: Correct the identified problem.

- Do: Synchronize the operating branch with main.

- Ask: Were code changes made?
    - Yes:
        - Execute: [workflow]/Analysis/AutomatedTests.md

- Ask: Were any corrections made or decisions accepted?
    - Yes:
        - Execute: [workflow]/Documents/Changes.md

- Ask: Do the changes change observable behavior for which previous verification
       is no longer sufficient and automated tests cannot establish correctness?
    - Yes:
        - Do: Identify the specific scenarios requiring live verification.
        - Execute: [workflow]/Repository/Commit.md
        - Execute: [workflow]/Execution/Handoff.md with Testing as the assigned role.

- Ask: Do the changes require further independent review?
    - Yes:
        - Execute: [workflow]/Repository/Commit.md
        - Execute: [workflow]/Execution/Handoff.md with CodeReview as the assigned role.

- Execute: [workflow]/Documents/Update.md
- Execute: [workflow]/Owner/Approval.md
- Execute: [workflow]/Execution/RoleSwitch.md
