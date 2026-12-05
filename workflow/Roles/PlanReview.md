# PlanReview

- Do: Validate the proposed design against the specification and source code.

- Execute: [workflow]/Wayne/Batman.md

- For each confirmed finding:
    - Ask: Does the finding invalidate a previous correction?
        - Yes:
            - Execute: [workflow]/Owner/Escalate.md
        - No:
            - Do: Correct the identified problem.

- Ask: Were any corrections made or decisions accepted?
    - Yes:
        - Execute: [workflow]/Documents/Changes.md

- Ask: Do the corrections substantially change the logical design?
    - Yes:
        - Execute: [workflow]/Repository/Commit.md
        - Execute: [workflow]/Execution/Handoff.md with PlanReview as the assigned role.

- Execute: [workflow]/Owner/Approval.md
- Execute: [workflow]/Execution/RoleSwitch.md
