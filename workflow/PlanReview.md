# PlanReview

- Validate the proposed design against the specification
  and source code.

- Execute ../wayne/batman.md.

- For each confirmed finding:
    - Does the finding invalidate a previous correction?
        Yes -> Execute Escalate.md.
        No -> Correct the identified problem.

- Were any corrections made or decisions accepted?
    Yes -> Execute Changes.md.

- Do the corrections substantially change the logical design?
    Yes:
        - Execute Commit.md.
        - Execute Handoff.md with PlanReview as the assigned role.

- Execute Approval.md.
- Execute RoleSwitch.md.
