# PlanReview

- Do: Validate the proposed design against the specification and source code.

- Execute: [workflow]/wayne/batman.md

- For each confirmed finding:
    - Ask: Does the finding invalidate a previous correction?
        - Yes:
            - Execute: [workflow]/Escalate.md
        - No:
            - Do: Correct the identified problem.

- Ask: Were any corrections made or decisions accepted?
    - Yes:
        - Execute: [workflow]/Changes.md

- Ask: Do the corrections substantially change the logical design?
    - Yes:
        - Execute: [workflow]/Commit.md
        - Execute: [workflow]/Handoff.md with PlanReview as the assigned role.

- Execute: [workflow]/Approval.md
- Execute: [workflow]/RoleSwitch.md
